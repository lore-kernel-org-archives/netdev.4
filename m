Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290780;
	b=aaIoPxXLBQsJ7MU74Mb0e+9KlNGRlHcYhWDzbo/IjFY7EwD1+Ui68ilIati/wLspezbu
	 glPZP8nB06zVcTCDOvQdPThO+baq57l0Ge9jz4nywAiu59YY7PM72Q/tI66szdpsZ/MD+
	 tUgmi9yFj4QVQ1jV/Dewqc/pim19EBDLIQil0Z0mPajSD5F42fbm2pXBZj2xgu0g3arEF
	 wM1qjtM0gJVHmgaDeZLjqlEtEc13jEywict+MLwPGovnFhmab7KB4SXHLNQtwbtEJ1LSr
	 MxffqMF/biTWXzVWnOe1LdUgXlkRKlpKcM3btB7haecOuqh8HWuzAvUA4DVxSTksmGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290780;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
	b=BxrdREuLJ8+dXRA5X+DbsplF/zS1Uy0tpwjRkNw81r2sec3J/FoY19c1xmV2Cjwluw+i
	 JOIb9kAyM84nkuIMLsA8QgaS6WXvMqD+0emIHqULDq5EsFSKFVpxbNhe2UPgxELareUHf
	 ubZsoiXBTMjBeLpRgCM4US59K7mQEP3nRn4j4S60Bo9mNb18Mbnt/5VmJ568mfvHjey1Z
	 auJAX0wnWOYAPmF1yiV8wU5Y/EyFs7uV9bJ+GJVug+Y4CZTa4pnDq/MgM7jdjWZB0D9XC
	 1FlaIxBHN+ascmz5InwDsfio2TPMOlDgtqsbU30xeMjiDKlhlaNZQGq7ruLpkR0fHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hddSJZxu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="B7A/1pN0";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CAC606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hddSJZxu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7A/1pN0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
	b=hddSJZxuLBRJt8KcxmRrv6p0y+DaKUO9gE+1VPAtOvzrwK0hUOMZeqQ9NuUNH+TD5fqw6b
	ODJ2X0rcdaenVPpeIxllVj2vaGF2sgXIDoBXNPfhHerbTlq/rrgo4wkOQ7QyL0Tk697woh
	Yhy9dp/0xKvwJZoA7cZF8lum6BNO7Iw=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-205-to6-v39SPyabqHwyLl8RTw-1; Thu, 3 Dec 2026 09:39:35 +0000
X-MC-Unique: to6-v39SPyabqHwyLl8RTw-1
X-Mimecast-MFC-AGG-ID: to6-v39SPyabqHwyLl8RTw_1796290774
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so11890725f8f.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 01:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796290773; x=1796895573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
        b=B7A/1pN0BgHMADHUcb1mYTBH4Q7bsPmy79X4ECe2oBXleJdH5PlLWMBEFLdetdk7Iu
         8WoLg05unsAD9AFr7vi+Ou6vZh+wA5Y9dgtm2YU4lYwolEYD6/bE4EDNKnHbvgA51pL+
         H5k+Acmyk8LpiZfxa1vj0zy+5us5LvQ91u6V3d3OudBFycJV/Fq1ALbpoFR5XnKtSm7D
         kqL/KD7vHBruzkFBR4Md75wjPAsz1oYrK14zb5pUzqSyc7OT+Ta+BYWfR0I2dMuyc7pg
         bLrbquPkDWbhmhojfrDniK5qyWpPbZ9i0dj9eo/gb//AUrdZTImJN1V74TzBALZA6osz
         EdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290773; x=1796895573;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
        b=gYrKTYbTZPPSd8drPKnmqzHiuEefCtRuYH+tvoalZIUjtn9nUg8q5XmGA8FBMu3/N4
         XM4FHF1bYIKkunU59JRsZFe+u/f7LbEe8P3Acgq7d6nlHULEIsxU68RG+q179bYQr9od
         ciERhimo3xA3TeElImMj+jWk5jRAcyPZ2QGYFtygbck3oMN+qTF5rDJkDldKctQrwMtg
         57CdrRxk/9Z7ysznls1P7f/r804PDmoN7EaDSoKaxcPl54J00+h8JGTtOPBuWyGPsCSM
         Q0jJ4wpjSJ6lROBfgZNZ2RLAfjnjR9BXyN7SHyFgQeI9MFgbagOzUC7pQa/1YgAsW1ya
         TzpQ==
X-Forwarded-Encrypted: i=1; AL+hErEO6Sj0zoZ/0x8Q50JDhw81fh60zrBIxnv59RVWgW3pR+7Fdtigd+gbARfVA2gx2t3K9If89YU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/Mwt9AIDprGoX8fW9APi2kOIAIrRD6zSlbNWPtiS9Q3bxiQsH
	9qxmch/x4kmlPHzjpSTDpwYEvJBWVUTdtJFU4zLOcKZkVpF4QLDLi8EH73ATi8g5kpL5jBauANI
	LH3B118f3ob3HOa1yJCFY8jtxPok3R44QK7DDzYDV2Zo2hxCSLSFm36dzDg==
X-Gm-Gg: AZFdTZc+xOv3pe9iVteHhF0Ev2dZhfD1jNTGPI+z6e8TNhY6Yd7B+oPm+bWoZxdf9gq
	uECpkbAdFyzPfvm2Nz5yvgNcGDBRrJId3rOjXNos+YJNzl/FsiF537hH4sZ4IOxm7r37qbdLMqm
	dIWqaS4NJt7OE8ZP41WheMwZuciGJke0ft1TrHFZXegNMO4zQLlSShTvzuGVDgpCf6/nMnVSXhx
	OpLa1jQ/IvgmZieudDIEKW1hseKB+7P1Bzdw/+E7miHZAX9mPpUo73FqtREtqJdXHmxSIFciDAG
	Q8CvNEkLhNMqEwcsENc2GQ0MGlOmL9A/hXBU0uv071tCEl1kXbQdSnVaOQqbBQ4AMBdcFfQh/jD
	Dq5/5XN/ee0KehY1CajPpzaHGbDzvrLhQVhO375ZSTAhQNO9F1F0C2UhJk/A/kNRL/19hS8fIkU
	tTAY3sszexiJNvtQzOBjEO820AnK7+fORnYp5dAZZHloo=
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr78428549f8f.6.1796290773151;
        Thu, 03 Dec 2026 01:39:33 -0800 (PST)
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr78428487f8f.6.1796290772679;
        Thu, 03 Dec 2026 01:39:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm59285875f8f.54.2026.12.03.01.39.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:39:32 -0800 (PST)
Message-ID: <c3a29edf-72c1-40a7-b05e-77fb15b2ce99@redhat.com>
Date: Thu, 3 Dec 2026 10:39:30 +0100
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
Subject: Re: [PATCH net] net/mlx5e: psp: Fix stack info leak in PSP device
 stats
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Willem de Bruijn <willemb@google.com>
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Raed Salem <raeds@nvidia.com>, Rahul Rameshbabu <rrameshbabu@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>
References: <20261126211115.767481-1-tariqt@nvidia.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126211115.767481-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 22:11, Tariq Toukan wrote:
> mlx5e_psp_get_stats() reads the PSP flow counters into an uninitialized
> on-stack struct. mlx5e_accel_psp_fs_get_stats_fill() ignores the
> mlx5_fc_query() return value, and a failed query, e.g. -ENOLINK when the
> device is in internal error state, leaves the counter fields unset. The
> uninitialized stack values are then reported to user space through the
> PSP get-stats netlink command.
> 
> Zero-initialize the struct, so the counters of a failed query read 0.
> 
> Fixes: b1346219e535 ("net/mlx5e: Add PSP stats support for Rx/Tx flows")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Since it's broken from day 1, and it's not critical, this is IMHO net-next
material at this point of the cycle.

/P
