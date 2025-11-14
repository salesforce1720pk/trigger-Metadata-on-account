import { LightningElement } from 'lwc';
import triggerCallout from '@salesforce/apex/TriggerMetadata.triggerCallout';
export default class TriggerMetadata extends LightningElement {
    triggerName = [];


    connectedCallback(){
        triggerCallout()
        .then(result=>{
            this.triggerName = result;
        })
        .catch(error => {
                console.error(error);
        });
    }
}
