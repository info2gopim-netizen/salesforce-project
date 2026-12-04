import { LightningElement,wire } from 'lwc';
import {openTab,
    EnclosingTabId,
    openSubtab,
    getFocusedTabInfo,
    setTabLabel,
    setTabIcon,
    setTabHighlighted,
    getAllTabInfo,
    focusTab,
    disableTabClose} from 'lightning/platformWorkspaceApi';

export default class WorkSpaceAPIs extends LightningElement {
    @wire(EnclosingTabId) enclosingTabId;

    //Open a new tab
    async openTab() {
        await openTab({
            pageReference: {
                type: 'standard__objectPage',
                attributes: {
                    objectApiName: 'Contact',
                    actionName: 'list'
                }
            },
            focus: true,
            label: 'Contacts List'
        });
    }

    //Open the subtab
    findEnclosingTabAndOpenSubtab() {
        openSubtab(this.enclosingTabId, {
            pageReference: {
                type: 'standard__objectPage',
                attributes: {
                    objectApiName: 'Contact',
                    actionName: 'list'
                }
            }
        });
    }

    //Change Label of focused tab
    async changeLabel() {
        const { tabId } = await getFocusedTabInfo();
        setTabLabel(tabId, 'Salesforce Bolt');
    }

    //Set icon on focused tab
    async setTabIcon() {
        const { tabId } = await getFocusedTabInfo();
        setTabIcon(tabId, 'utility:animal_and_nature', {
            iconAlt: 'Animal and Nature'
        });
    }

    //Highlight focused tab
    async highlightTab(event) {
        const { tabId } = await getFocusedTabInfo();
        setTabHighlighted(tabId, true, {
            pulse: true,
            state: 'warning'
        });
    }

    //Navigate to next tab
    async nextTab() {
        const { tabId } = await getFocusedTabInfo();
        const allTabs = await getAllTabInfo();
        const selectedTabIndex = allTabs.findIndex(
            (possibleNextTab) => possibleNextTab.tabId === tabId
        );
        const nextTabId = allTabs[selectedTabIndex + 1].tabId;

        await focusTab(nextTabId);
    }

    //Navigate to previous tab
    async previousTab() {
        const { tabId } = await getFocusedTabInfo();
        const allTabs = await getAllTabInfo();
        const selectedTabIndex = allTabs.findIndex(
            (possibleNextTab) => possibleNextTab.tabId === tabId
        );
        const nextTabId = allTabs[selectedTabIndex - 1].tabId;

        await focusTab(nextTabId);
    }

    //Disable tab close button
    async disableTabClose(event) {
        const { tabId } = await getFocusedTabInfo();
        await disableTabClose(tabId, true);
    }

    //Enable tab close button
    async enableTabClose(event) {
        const { tabId } = await getFocusedTabInfo();
        await disableTabClose(tabId, false);
    }
}