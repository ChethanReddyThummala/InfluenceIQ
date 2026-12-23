
import { LightningElement, wire } from 'lwc';
import { loadScript } from 'lightning/platformResourceLoader';
import ChartJS from '@salesforce/resourceUrl/ChartJS';
import getLeaderboard from '@salesforce/apex/InfluencerLeaderboardController.getLeaderboard';

export default class InfluencerLeaderboard extends LightningElement {

    influencers;
    error;

    selectedPlatform = 'All';
    selectedNiche = 'All';
    searchKey = '';

    chartJsInitialized = false;
    chartJsLoading = false;

    scoreChart;
    followersChart;

    @wire(getLeaderboard)
    wiredLeaderboard({ data, error }) {
        if (data) {
            this.influencers = data;
            this.error = undefined;
            this.updateCharts();
        } else if (error) {
            this.error = error;
            this.influencers = undefined;
        }
    }

    renderedCallback() {
        if (this.chartJsInitialized || this.chartJsLoading) {
            return;
        }

        this.chartJsLoading = true;

        loadScript(this, ChartJS + '/chart.umd.min.js')
            .then(() => {
                this.chartJsInitialized = true;
                this.chartJsLoading = false;
                this.updateCharts();
            })
            .catch(error => {
                this.chartJsLoading = false;
                this.error = error;
                console.error('Chart.js loading failed:', error);
            });
    }

    get columns() {
        return [
            { label: 'Influencer Name', fieldName: 'Name', type: 'text' },
            { label: 'Platform', fieldName: 'Platform__c', type: 'text' },
            { label: 'Niche', fieldName: 'Nic__c', type: 'text' },
            { label: 'Followers', fieldName: 'Fo__c', type: 'number' },
            { label: 'Engagement', fieldName: 'Engage__c', type: 'number' },
            { label: 'Influence Score', fieldName: 'Influence__c', type: 'number' }
        ];
    }

    get platformOptions() {
        return [
            { label: 'All Platforms', value: 'All' },
            { label: 'Instagram', value: 'Instagram' },
            { label: 'Facebook', value: 'Facebook' },
            { label: 'YouTube', value: 'YouTube' }
        ];
    }

    get nicheOptions() {
        return [
            { label: 'All Niches', value: 'All' },
            { label: 'Food', value: 'Food' },
            { label: 'Gaming', value: 'Gaming' },
            { label: 'Technology', value: 'Technology' },
            { label: 'Education', value: 'Education' }
        ];
    }

    get filteredInfluencers() {
        if (!this.influencers) {
            return [];
        }

        return this.influencers.filter(item => {

            const platformMatch =
                this.selectedPlatform === 'All' ||
                item.Platform__c === this.selectedPlatform;

            const nicheMatch =
                this.selectedNiche === 'All' ||
                item.Nic__c === this.selectedNiche;

            const searchMatch =
                item.Name.toLowerCase().includes(
                    this.searchKey.toLowerCase()
                );

            return platformMatch && nicheMatch && searchMatch;
        });
    }

    updateCharts() {

        if (
            !this.chartJsInitialized ||
            !this.influencers
        ) {
            return;
        }

        const scoreCanvas = this.template.querySelector('.scoreChart');
        const followersCanvas = this.template.querySelector('.followersChart');

        if (!scoreCanvas || !followersCanvas) {
            return;
        }

        // Get the actual Chart.js constructor
        const ChartConstructor =
            window.Chart?.Chart || window.Chart;

        if (typeof ChartConstructor !== 'function') {
            this.error = new Error('Chart.js constructor is unavailable.');
            console.error('Chart.js constructor not found:', window.Chart);
            return;
        }

        const records = this.filteredInfluencers;

        const names = records.map(item => item.Name);
        const scores = records.map(item => item.Influence__c || 0);
        const followers = records.map(item => item.Fo__c || 0);

        try {

            // Destroy previous charts before creating new ones
            if (this.scoreChart) {
                this.scoreChart.destroy();
            }

            if (this.followersChart) {
                this.followersChart.destroy();
            }

            this.scoreChart = new ChartConstructor(scoreCanvas, {
                type: 'bar',

                data: {
                    labels: names,
                    datasets: [{
                        label: 'Influence Score',
                        data: scores,
                        backgroundColor: '#2196F3'
                    }]
                },

                options: {
                    responsive: true,
                    maintainAspectRatio: false,

                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });

            this.followersChart = new ChartConstructor(followersCanvas, {
                type: 'bar',

                data: {
                    labels: names,
                    datasets: [{
                        label: 'Followers',
                        data: followers,
                        backgroundColor: '#4CAF50'
                    }]
                },

                options: {
                    responsive: true,
                    maintainAspectRatio: false,

                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });

            this.error = undefined;

        } catch (error) {
            this.error = error;
            console.error('Chart rendering failed:', error);
        }
    }

    handlePlatformChange(event) {
        this.selectedPlatform = event.detail.value;
        this.updateCharts();
    }

    handleNicheChange(event) {
        this.selectedNiche = event.detail.value;
        this.updateCharts();
    }

    handleSearch(event) {
        this.searchKey = event.target.value;
        this.updateCharts();
    }

    handleClear() {
        this.selectedPlatform = 'All';
        this.selectedNiche = 'All';
        this.searchKey = '';

        const searchInput = this.template.querySelector('lightning-input');

        if (searchInput) {
            searchInput.value = '';
        }

        this.updateCharts();
    }
}
