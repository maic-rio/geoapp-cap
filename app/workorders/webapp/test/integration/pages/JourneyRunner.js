sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"workorders/test/integration/pages/WorkOrdersList.gen",
	"workorders/test/integration/pages/WorkOrdersObjectPage.gen"
], function (JourneyRunner, WorkOrdersListGenerated, WorkOrdersObjectPageGenerated) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('workorders') + '/test/flp.html#app-preview',
        pages: {
			onTheWorkOrdersListGenerated: WorkOrdersListGenerated,
			onTheWorkOrdersObjectPageGenerated: WorkOrdersObjectPageGenerated
        },
        async: true
    });

    return runner;
});

