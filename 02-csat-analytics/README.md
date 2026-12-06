# Customer Satisfaction (CSAT) Analytics

**Tools:** Microsoft Power BI, Excel

## Business problem
A call centre wants to know what drives customer satisfaction and where its service falls short. The analysis looks across channels, call centres, call reasons and response times.

## Dataset
- 32,740 customer service calls, October 2020
- 4 channels (Call-Center, Chatbot, Email, Web), 4 call centres, all US states
- Fields: sentiment, call reason, SLA status, call duration, CSAT survey score

## Dashboard
![CSAT Analytics dashboard](images/dashboard.png)

KPIs: **32,740 calls**, **average CSAT 5.55 / 10**, **37% survey response rate**, **25-minute average call**. The dashboard also breaks calls down by state, reason, channel, daily trend and SLA, with slicers for sentiment and call centre.

## Key findings
- **Sentiment drives satisfaction.** Average CSAT rises from 2.46 (Very Negative) to 9.49 (Very Positive). Channel, call centre, call length and response time barely change it (5.47 to 5.64).
- **Most calls are about billing.** Billing questions are 71% of calls (23,305).
- **More than a third of calls miss the SLA.** 37.4% of calls fall outside the SLA, and the rate is the same in every channel and centre, so it is a company-wide staffing issue.
- **Few customers are happy.** Only 13.5% scored 9 or 10, while 51.9% of calls had negative sentiment.
- **Digital channels carry most of the load.** They already handle 67.7% of contacts, but every Payments call still goes through the Call-Center.

## Recommendations
- Reduce billing calls at the source with clearer bills and proactive messages.
- Move payment help to the chatbot and web portal.
- Send proactive outage alerts.
- Prioritise resolving calls from negative-sentiment customers.
- Raise the survey response rate with one-question surveys sent right after the interaction.

## Files
| File | What it is |
| --- | --- |
| `CSAT_Analytics_Dashboard.pbix` | Power BI dashboard |
| `CSAT_Analytics_Insights_Report.docx` | Insights and recommendations report |
| `CSAT_Analytics_Presentation.pptx` | Stakeholder presentation |
| `CSAT_Dashboard_Visualizations.docx` | Dashboard and chart screenshots |
