class PingController < ApplicationController
    def ping
    # ok: glappsec_insecure-regex
      if params[:ip] =~ /\A^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$\z/
        render :text => `ping -c 4 #{params[:ip]}`
      else
    # ruleid: glappsec_insecure-regex
        text = /^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$/
      end
    end
  end