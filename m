Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672880;
	b=kP2P7SLS2esQcj71q7kESgaotSfxyPMzn320fu8royjzXi7SKisQg/QRnDXk5H7xCGfn
	 nhjrPN7XRfUUJq2fByZJW7PXIby8Dx8hzlL/ybQxRWgZkbKUI4ecbmw7BZrFB38VGB64q
	 uardexxRahdRSLwdvettcr1Q0X8k15lEQkYzmY6+itJf1CGGyV0sJKqCAGkxtSKIqB5XX
	 kvupB++DmynH4bHlNZlaQ02Ll4A/BexbyxZljMFzxpxZ7xG2K0myjWYtU7W0uqHSt84KP
	 31AImaCCs88r2UBF5ejgO8JaAHFaKe6cW01EFw+1x2mEK8DkSqHGZyf4C9hnoA+4KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672880;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
	b=DZgyFsDhk9V9sSxBsl4B1mfIFYhJkjOE22dpl7T0hr5WvWMSj23cyI2zs1GDjzIC2PPE
	 C/dFsb5WNdarXEjL/8a24FM1tGqq1xmK/33ijsfylg+VGa5M1AezjIshJyhtv7HbKjrBu
	 NrUIm+IKdGIxeJOexnz2UmUkIQ/OMrtJXVaLdDkhSzOJ/mJvo3TkYLGJgoRQHPFhAD9g7
	 TZa4OWmxemyHoXF2tF/yOnHpSNN+x1LhqSP9vcqiqBjP0GW/i7nMYTHAEmluSMHsIKug8
	 muFTGhl/e7kfPdA1O/nA2qfXLF9znkUGtJYW3kKOoHKoICFZ2eQCAF5YzXccm4Svf8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LXhzCDlg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYUrkEf6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F5606A6AE
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182F5606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LXhzCDlg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYUrkEf6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797672879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
	b=LXhzCDlgSMYYPWScQJW/pTN2fZr3J+ksel1y2ZupyRbU5nCXKnfk8/QLbv+098P+yi77+h
	4Z062S4d0/kQYh5kmP0h0QyDmMEwfcwm+KAmg4IrKJfV+BYpT5mCll7jg54qJpQNn3iAxZ
	LLKNi39spZgYCKHvTepI49b2Xym39wc=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-529-4JD6i6oOOL-FsLaFpOovVw-1; Sat, 19 Dec 2026 09:34:37 +0000
X-MC-Unique: 4JD6i6oOOL-FsLaFpOovVw-1
X-Mimecast-MFC-AGG-ID: 4JD6i6oOOL-FsLaFpOovVw_1797672876
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4eb3f785deaso940401f8f.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797672876; x=1798277676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
        b=LYUrkEf6IHh4G4U/H80gVgveeO7EUcojwafr5zjfWHqYI/ivYRBnAWJRNpVHybdP5o
         HYTOr4yJi5+wjxY1ljl51bKO6mLnHtsvjoZl/twX27eNLWX0z4o1Wgq0ggpQDaRegNha
         xR04bECpIF4R9fGQpYHAilQ7R9s7JYuwvhj40nnHEvNmIjub05rSlWpq28vmg/diblKw
         04NX6M/fLOMmHPRt1VgHGMJACirg9ll1XfkMfY9QIO5d0d2Lhqtt83YEL7v+ylMR2TKz
         tFat7o6p3DF+vqEZ0b2vXFfgslcEfHda6TVpjyd3yb37I+4n9VJd+gxyZuZwgIcwM5K1
         zSHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672876; x=1798277676;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
        b=JS2gp9SRCOdT8Eg+fBCoutEXotNmTMYNRcBud5+ItG5tCpzeKi6RxGVtGWUQc1+NI0
         xZkKSE29/wpeF46f7CgR+LxKp4moXEtFoyMsaW6Po+OIeOCT8AM2VV9t5pwVne+j3iq/
         Uy5nO9mH/V7EDWYsPPZ2349IIGu7YWWd6mdr9u7d2i4KvNJcrJ+NjNc/B3G6YSWgmBIo
         q2HV6XEzOJ5NJyzJ/3/XO7BbBSv0KOPVQ4SH8FHhfdo0r1Z7GXvwFfuZ8fsRMSJ+Yhul
         vmFzd8FQVJdZkHH9UYeh4j8TnYXk3KAcdHMXmPqclVIhs4pq+Bkp3WAt1UISN9Mm1QuV
         7krw==
X-Forwarded-Encrypted: i=1; AL+hErHXeRhrhaMLuGlfNvTm8oatRrqrrg+hsyldyfERr2B9VzOaFSfFjcjU3JT9I1+ZlPGho5ncjB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtAdWZfB2qQltKO2hYiqckyAbrSlNTGB1JpcP/2JvMKchGeFln
	a3z7K924J/q5fiuyvgehUUNwiDarNfGwjOuR/2y7tQpWtZTtJcvqbDZx4cic2+W6hl1UVZKPnLy
	STf9e1LvAJB7zxZYt9XQZW/x3JXdaqP6kDYFSKjcRsneMN9jum2lineDhog==
X-Gm-Gg: AZFdTZd2/oWvpdbQAR5I+cuYAXnkT3tCNG3RA5f+o7jQx28EKAjpFopOtUw4l16od2c
	HfERL21CF15G4Z7VqiEty5oGvgT3AtjkbplPLXLs3rDy9K5+Z+flq3uTUGmdBJJjlsRFCjebez/
	wuQoY8JKb2UHWQ5fQqV8yMxGeZsYONfleEbAtV3x8Ngngdr/8OMY1WtdwTStaJPFUpIIxWMwRAQ
	MpxCFmDzKOcixNqS6bTulwB7T1+LQlAt/vdy9QWXLwpWnMvfW2hcWlHPPPlLOi8ks6E4M2mlKdr
	kppwj4FkcOeN3ZfIFrTkkopodN8RAHli/l1sj3la1qNk4W6BlYLQCKyHVdSvdcGuwaqpypPe30R
	lJK6+CWOVDvpj2eP9/tkAieM/DtzaZzMp9A3kNaZeR1cATORzJxmvjFxWsbQ8u6tUZc4dxEsJPM
	hBOq9h3tFz8XRqa/3uibaCvVcE5oBF+a8ioejk4ZdH15S5ILjsc3X8eb4=
X-Received: by 2002:a05:6000:5ca:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4ee52caea40mr5433097f8f.18.1797672876166;
        Sat, 19 Dec 2026 01:34:36 -0800 (PST)
X-Received: by 2002:a05:6000:5ca:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4ee52caea40mr5433052f8f.18.1797672875733;
        Sat, 19 Dec 2026 01:34:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460f8sm2964828f8f.18.2026.12.19.01.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:34:35 -0800 (PST)
Message-ID: <cd05f3d2-1e24-4004-9159-f38e4ffb12f6@redhat.com>
Date: Sat, 19 Dec 2026 10:34:34 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next] net: pse-pd: pd692x0: log a firmware problem
 only once
To: Carlo Szelinsky <github@szelinsky.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212204117.2705444-1-github@szelinsky.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261212204117.2705444-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 21:41, Carlo Szelinsky wrote:
> With an old or broken firmware, or during an update, most driver ops
> log an error on each call. A tool that reads the PSE status in a loop
> fills the log with the same line.
> 
> Log the message only when the error changes. The caller still gets
> the error code. A failed update does not always log a line, so clear
> the logged error when an update starts. The next op then logs the
> state again.
> 
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
> ---
> Build tested only. I do not have pd692x0 hardware. Kory, can you test
> it? The AI review of the PSE LED series found this flood:
> https://lore.kernel.org/r/179677684920.3148.12008346487296489577@kernel.org
> 
> The stuck PREPARE state and the race at the start of an update are
> fixed by my pd692x0 series for net:
> https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de
> 
>   drivers/net/pse-pd/pd692x0.c | 32 ++++++++++++++++++++++++++------
>   1 file changed, 26 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
> index 665c1aaea981..2619bb38a5c1 100644
> --- a/drivers/net/pse-pd/pd692x0.c
> +++ b/drivers/net/pse-pd/pd692x0.c
> @@ -100,6 +100,7 @@ struct pd692x0_priv {
>   	struct device_node *np;
>   
>   	enum pd692x0_fw_state fw_state;
> +	int fw_logged_err;
>   	struct fw_upload *fwl;
>   	bool cancel_request;
>   
> @@ -398,21 +399,36 @@ static struct pd692x0_priv *to_pd692x0_priv(struct pse_controller_dev *pcdev)
>   
>   static int pd692x0_fw_unavailable(struct pd692x0_priv *priv)
>   {
> +	int ret;
> +
>   	switch (priv->fw_state) {
>   	case PD692X0_FW_OK:
> -		return 0;
> +		ret = 0;
> +		break;
>   	case PD692X0_FW_PREPARE:
>   	case PD692X0_FW_WRITE:
>   	case PD692X0_FW_COMPLETE:
> -		dev_err(&priv->client->dev, "Firmware update in progress!\n");

What about dev_level_ratelimited instead?

/P
