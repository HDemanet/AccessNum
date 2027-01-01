class PagesController < ApplicationController
  def home
  end

  def simulate
    # N'accepter que des adresses web : une URL "javascript:" exécuterait du code sur le site
    url = params[:url].to_s.strip
    @url = url if url.match?(%r{\Ahttps?://}i)

    response.headers['X-Frame-Options'] = 'SAMEORIGIN'
  end

  def about
  end

  def me
  end

  def plan_du_site
  end

  def mentions_legales
  end

  def accessibilite
  end
end
