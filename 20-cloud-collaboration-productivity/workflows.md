# Cloud Collaboration and Productivity Workflows

## Gmail

- Labels + filters to route mail automatically (e.g. all mail from a
  professor goes to a "College" label).
- Templates (canned responses) for repeated mails like internship follow-ups.

## Calendar

- Shared calendars for a team; "Find a time" to schedule across time zones.
- Appointment schedules for office hours or mentor slots.

## Meet

- Schedule from Calendar, record (with consent), live captions, breakout rooms.
- Use Companion mode when joining from a meeting room.

## Drive + Sheets

- Shared drives for a team — files belong to the team, not one person.
- Sheets: data validation, conditional formatting, and `IMPORTRANGE` to
  combine sheets. Example: a hackathon team tracker with one sheet per team
  and a master sheet that pulls them together.

## AppSheet — turn a sheet into an app

Outline of the lab app (an equipment checkout tracker):

1. **Data:** a Google Sheet with columns: Item, Borrower, Date out,
   Date due, Returned (Yes/No).
2. **Views:** a table view of all items, a form view to check an item out,
   a deck view filtered to overdue items.
3. **Actions:** "Mark returned" button that sets Returned = Yes.
4. **Automation:** email the borrower when Date due passes and Returned is No.
5. **Security:** only signed-in users in the team domain can use the app.
