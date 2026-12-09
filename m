Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818346;
	b=tBoCuBsnw3EiJWVlki32wh38N4v0pCR2sLEFN3rleJ0WkM3Z8ZMedVeT48LoLEizCL74
	 g6g2TCCeBGgI72RGrm5e3Qj2iC7XaPdnf6NJeMDbTOrreiN86cqzJ7FdoJc6/2JQWLKHI
	 GbX9GYADK0/sCahQEgPL75m5Q02+hQVHxSTZ2G042CsbCxxgr+wpVltzEWWpYxGrO318I
	 qY8svZu6UtdfgeLx7MHr7yIqOb+eSGoLDNrIzc+6uapb9FonR3Gy3Jxbsds7+TDRJyCSu
	 fHhMZkwZJOkdamBANa7h6Hh8mA022rLbR/C8iopR52s0Nqdiyky+JnRj9g8+YJ1lSPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818346;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zOE2qBLEn6fAQgYzgWCe4r0I2R94elkK1bAjPYjZv7k=;
	b=3bvf7PDJw4l7k9z63OijybMVACSjTRKFRdLTeVf2car4v5Gr8K+37cs2sPSEnkI2IqpN
	 fsjiEuIw8aYgDT02x53KprY7r0copUS/9QaYD5eDmhum1TPr+qgSDP8ngvrt+DXiNAFLl
	 NpkfkxVrlD0VgnMPO9PEoaYN6akfufshng3WUDPZb/eHR3KbHhcmcj4wwmWO7SFHC5aI3
	 wfmcB2e7HMCiQh7jvwbzfbhjd/j81kCnVIEHgv9GUPKjYcDCGLfCQ+G+AG23J7Gy1OcrY
	 fAK5lHselgE+cY56a15tJs8gWGPD7T7WMYurgsAi7ZmMqttanoYILg5elvVwd5XQXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQ3nPC+4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="heU/czwq";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BD6606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQ3nPC+4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=heU/czwq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796818344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zOE2qBLEn6fAQgYzgWCe4r0I2R94elkK1bAjPYjZv7k=;
	b=JQ3nPC+4JI4bqJOYYeG+ZQJEWvlaURBileO0ENeC8Ef04eglecr/sFJGJ+Fh/zdBsbTOiI
	8JkxxF1hSlRkO76aoTRXECG96R7MTz8xtAyFdbPudbvsfUd3/j7U7r/MJJH7kB8calrhQb
	Rbnyu7+ZRdAztSYbRZqWRc7FZIc0h/E=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-22-rRhNRpIyPkObj9v4ytkPcA-1; Wed, 9 Dec 2026 12:12:22 +0000
X-MC-Unique: rRhNRpIyPkObj9v4ytkPcA-1
X-Mimecast-MFC-AGG-ID: rRhNRpIyPkObj9v4ytkPcA_1796818341
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48fcb657f32so451339f8f.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796818341; x=1797423141; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOE2qBLEn6fAQgYzgWCe4r0I2R94elkK1bAjPYjZv7k=;
        b=heU/czwq4nja5a1MUOvG5RVSxxqgETlbrnMfyCEI0EB4km8qqk28mLHqU9NZAuGJ7y
         1/47aUBhS14JBH2UhZXAO4eYPIGcoCc3pgSqYeZVL4F0XoSDri4RHPa+y2YOhY25VdUA
         WK+dj6NInig2dmod9csKrTcIlDrRh9BRg8MIYiesHeB2bw2tQbUYkKg8sFD7rWSmVIST
         0C2T9JB4m/HB8R0iLgSz0sr2xb27Ux03l3QOJybRTzPVjHIZrTC/l1OpnNbe/TuWGWad
         NRxtpUwDoQ8WMBJ5NIE6ctMbn7FSTLqXOQoObC16Gkt/d6VX41gxLHTwHwz2V1X1t/mz
         SwuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818341; x=1797423141;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOE2qBLEn6fAQgYzgWCe4r0I2R94elkK1bAjPYjZv7k=;
        b=sJL8mBx8gv09B042dcvdpTE53TPzyxkQ5mFQ8w2PvhZh4aZEDx/N0bLC2ZHb1napHo
         VpUD4hz339f0CJWolB50UdIWdBYI2fPBm5N9NwuLi7yTwtsdpBMxXLMAjCqBb1Ce1Egu
         rrr3QFPqDFcaUnMdRycXvlAfrW5ECg1wjX7t1T3AqyraRqx4N6m4LFWWtdlzUoDUI4/7
         q2Meu3iOzS2Au6mz1M/+ISEBOo6q1+Xc1GpP/WyHoVz30oKWpXu9XDkhmnF9ydYe00EP
         DFQQigWk/frvzY/lk5jr2xvAh+3I1Dl+C/F7n64Y28/OoxBHM3PEmWZdAdE+5FZqsNQW
         J1WQ==
X-Forwarded-Encrypted: i=1; AL+hErFRiNIRmgW9J2QCGI3NLt4eoVZ7evBTPlaVMZk+S2XSQa0AwRF5IJ/hr9Tilu+1UQzwf8GrxJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQOoLzbPzxfrAs6Isd9Ouu4FdNYMWUMu7CQMJAJWb6RIHb8WD2
	Y7mkBKC8Hgd6TSvLwd/0Vz/5oU30UjYvoFnuUVg1aB1XKPRXQVimWbIYZke49IU9Z+uEObE1Ypr
	vqolUe8BSIBrSH/wQVhDoEcZBnbfvebRrmEJaSGDEh0PWpxJBmptZ5AQwlwlCoPVAzw==
X-Gm-Gg: AZFdTZcAxrCFoQuH2j/v/BSU2gyxSx3+vg01zuf8EM5Fd/wtcJ9r+LbOdQEwzKHVgBd
	iIE8ewOA6/RqGBnfi6OAhBMpmdQVb5dmcyMPqerlI0EmGceV3zzD9W/HJ6QL7R9n9/QnYyubXks
	mRw+5KSKTCu2GgFdJTJyyVwji1GA03lw6ATr+M+oJVhnzBi+D3JOGtYYQGBxIiIBP252kOkEFt2
	Egywz/l9sKOyjgIEfM2E7/eEcjUtJJlKvOlV8UG0axKfO44WpUON2dyQUW5/IDOA3eCBceIUXuX
	rSliaEBlW1djt1DxkB0BERhoPEksuZxNwE0SL1raJAIhXY7kxTD70aifHYPJOxGnsSB9TgoPo0D
	bSAqMkeRWtCP7VnNddgQc/jknJaUDCeT4uiERKJUMva97BQhd8qx4Gq78+g5x10sMBMUiG1oqOj
	WgyUj319IgDhBZSE+SUgBhb3kc5UyqIeR1k7LIRrPywy4=
X-Received: by 2002:a05:6000:29d9:b0:491:971a:c568 with SMTP id ffacd0b85a97d-4e046db9c76mr3338509f8f.10.1796818341281;
        Wed, 09 Dec 2026 04:12:21 -0800 (PST)
X-Received: by 2002:a05:6000:29d9:b0:491:971a:c568 with SMTP id ffacd0b85a97d-4e046db9c76mr3338472f8f.10.1796818340831;
        Wed, 09 Dec 2026 04:12:20 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm6455181f8f.38.2026.12.09.04.12.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:12:20 -0800 (PST)
Message-ID: <364202e0-0619-401b-8192-b77942e57164@redhat.com>
Date: Wed, 9 Dec 2026 13:12:19 +0100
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
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: arkadiusz.kubalewski@intel.com, poros@redhat.com,
 david.m.ertman@intel.com, marcin.szycik@intel.com,
 przemyslaw.kitszel@intel.com, willemb@google.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, davem@davemloft.net, kuba@kernel.org,
 netdev@vger.kernel.org
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 01:22, Tony Nguyen wrote:
> Arkadiusz Kubalewski adds support for an unmanaged DPLL interface on
> E830 devices. Enabling users to check the DPLL lock status and obtain
> relevant configuration information through the DPLL netlink, even though
> the physical DPLL settings are hard coded within the hardware.
> 
> Petr Oros improves generic DPLL pin descriptions using firmware provided
> classifications to assign unique, correctly typed labels.
> 
> Dave Ertman corrects the driver's reporting of maximum traffic classes
> when it is 8.
> 
> Marcin Szycik reduces an excessive memory allocation to a smaller one.
> 
> The following are changes since commit c63b67b946fcd4efb24439f70ee081dfa485dc40:
>    tools: ynl: reject missing regen path argument
> and are available in the git repository at:
>    git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue 100GbE
Could you please comment on the sashiko feedback?

/P
