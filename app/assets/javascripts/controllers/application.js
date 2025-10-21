// This is your Stimulus application entrypoint
// Learn more at: https://stimulus.hotwired.dev/handbook/introduction

import { Application } from "@hotwired/stimulus"

const application = Application.start()

// Configure Stimulus development experience
application.debug = false
window.Stimulus = application

export { application }
