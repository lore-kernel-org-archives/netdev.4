Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814884;
	b=aVWTdxGhdfUdtFW49oanWJfbnLgRCp7tLhk6zl7sSIvAI514dTV99AL30ZibBpFP898b
	 zn2VT8n/0mfw9ekhOHI9P2K9oqHYm6z+pbmJDh/uuFquLPf5F7XOzUuvu/WFQmX6u5cE/
	 So9Mj3cRscV/5+7WY176SPIm+sRINj/t9ZvF/cWrEPe8RJUz73Kt7OU4z6B/TzgRbiv9b
	 5RhXkq3eFxv8XGtBTV8rSn/ZvpXD5bSvZhIp5k/N9L/hDq4AEMKURxrQhvGPkHwZrSIeQ
	 8mr6mdCb4seL6E/SBgRgfUWmkxqo80M4/n0fbb2y85sCNsd7ms2MpIDH+R/9sKOPCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814884;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
	b=cywPFsbi+qJ+JTeAavYs4jySEPdREgSnc7EdwzLsx8cWJfRDwDZ17vOa6z9u7N9TLqz5
	 PoumkCEDYdRW+FQOWZPXaYrm3nSddbpN39AXtn+wyaOGS5HV3bOGVvg0QXiagkEjJC1XV
	 0YeI6yZvBQ+g2zSJUXHYeg5ZjkmOE/eohC9248Toq1O7OV8UFhy3PFvxaddUbIOhyoHdI
	 uDKFuS6wocJtmEd3gmFNWgv7prwphpfhiuoMfjcNzZ28ELfW1KYKex1FkYohzljYKX6pU
	 FF5j0FTlqm0gMKRy/H5CYuNqKTzW+aMuFIYyQsxOlknfV7PG7JmclNJVGzal6iUdcWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFy8rcgt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ccMBWdc9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3633A606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3633A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OFy8rcgt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ccMBWdc9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814884;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
	b=OFy8rcgtHP5/1CrLgkI7nuMYxg8bY2CfN9D7hiZHk/VpClqk5FolR3sXje8V85hPtPVFC5
	Sztnh31mW1HRxTFYUT209XGx49XQ/pTRW4JoiENneJU2n2QlbiikEpGuA1tvbt3Y5UltFJ
	EX/ubSmOMHXEXabFCUth/eAp3MC4YNw=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-BA79RffJOaG0T10RT-eyzQ-1; Wed, 9 Dec 2026 11:14:41 +0000
X-MC-Unique: BA79RffJOaG0T10RT-eyzQ-1
X-Mimecast-MFC-AGG-ID: BA79RffJOaG0T10RT-eyzQ_1796814880
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so684057f8f.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796814880; x=1797419680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
        b=ccMBWdc9u8tCq64QQypIFnJ1EPmtnlYNlt5MPprE1XySPacRyXnFn1RmOfTw7TG3wu
         h7svZQiOmo+UkSkozbvfDW/6nMUVWih4azJedgE5V4U6/oC1/hm7JA7o7jQCY0svz3J8
         Lb5pDn5+aSISG+KSIExA5L+w7bpHxWK8KHhVZa+l9sxx0RRtrtMIrZLjJTOlM6/k65r9
         XT1+4w/4lQYAfbvTaYf2VrCgHwJtbvUb+jGVKxc/z2ho9hDHmnwCBDpMg/lnow/1FIZl
         GhGnzyuYBsY5i1FJT7Tfjxza5WMjjP20s4wYvUeLxxDGnYW4rJBHyTIeLbH1BU1SfCTB
         lcxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814880; x=1797419680;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G8T5akmSnTxYkXjHZg9yHRl0evIMJv/mLpBDuKw42Fo=;
        b=HQabKOBi4aINm0wCPX6/SeBxOh/LeNx5zE3UTLwkuGc11mxnXpMEsOAoUNiR31V242
         N4bSnXkZIEO5huEHafbBXv9+GnWAGIbADU52fbvPFz8/36hf9x26xpUXYd5ptInlXFin
         svW67qbeYBAw7/BtJS0QePzuSRECBr7n/YJCAsuyZrY6SJoTWyFTpBhgmOeNm4VvikCd
         dxKbOT9l7eXSvg3LJFE/PPXYwNDhCzJjQcc+RozQMlXH3ijNhRrq5No1BS/jdOL5yxVS
         tpFgi0bTDSiqAc1S/M8BOkpyx9XdNbkUTTwMpVI3tvVh0J563hMrZPVoIJHR6PtGSyO5
         0ZZg==
X-Forwarded-Encrypted: i=1; AL+hErEYDXVDTifukdSnVShH8ebPlOtKE7wY/MlBBV+m/J872UBd0wwNje6Pw69Bs7+wgRP+RUeGJlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdAkmsZ1ck32i0u+JsLYDhNtFksH89zcmtJD6UuITIls+B78mn
	XqqksQEHD065ot3djGBOVOql3oAoXYrRwc4MirmIBUHEDEG2JHfPPBtE7JEaTrf2isbkaw65MIU
	r4aiPHuBvIpVnuvXl7AeWnxBoTe/fZsrKybS0ZojkSYaemxpdC4ctXfE1/g==
X-Gm-Gg: AZFdTZf5AfqjzSIJxVqy3KWUschVLoEUOi5cuem7hZFS/U6zy2oWdoz+1O6dj4T+BPQ
	8m291tI9+i+D8O2sxJpXO8u+AsC099rKUbzIGjTbRh5e1n+uLpzzu75s+Vf188fX0rGdQG2APZ0
	9LCrv7XJ+wu0ZKpsqdlNBxKn/FHP7xbZ+6Rwqn+9Mdhg1Ga1YunS52ZTUWaGIE4GiQsLct2HKVh
	bJE3+bcZMng4ok0txu2CpvvHCIGGlkhxmC/4HIqXzvOCfVsZJteBDkBiXyNp3VBQj8ko06qHs3b
	Ospl0OUwxO7dyGLoeRzj2aKIcd3cZdkCMC6HXi88AG+t2eEQm0Q4OCLIzy6+W0H+C2KhzDso/BL
	J8zZkUMVHwXQn2pRKDlEjChuwSFBECuwouYVEKaCuD0PpL4yIQ2fLNiX34ipQhyavgELUiCaXn7
	JlnWkayJPAREO5d74MtGnscF4dTdbjgVaEsxUo+APKtrc=
X-Received: by 2002:a05:6000:3106:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4e0427bd9b9mr3809531f8f.7.1796814880338;
        Wed, 09 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:6000:3106:b0:4a7:a8f:527a with SMTP id ffacd0b85a97d-4e0427bd9b9mr3809474f8f.7.1796814879861;
        Wed, 09 Dec 2026 03:14:39 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0290061b6sm5453175f8f.34.2026.12.09.03.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:14:39 -0800 (PST)
Message-ID: <93ed92ea-e840-45fd-9006-5d71c4c70e1d@redhat.com>
Date: Wed, 9 Dec 2026 12:14:37 +0100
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
Subject: Re: [PATCH net-next v2 5/7] net: dsa: microchip: ksz9477: do not
 learn addresses on the CPU port
To: netdev-bot+sashiko@kernel.org, o.rempel@pengutronix.de
Cc: woojung.huh@microchip.com, UNGLinuxDriver@microchip.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, daniel@makrotopia.org,
 horms@kernel.org, f.fainelli@gmail.com, razor@blackwall.org,
 idosch@nvidia.com, netdev@vger.kernel.org, bridge@lists.linux.dev,
 kernel@pengutronix.de
References: <20261201-ksz-stp-link-local-v2-5-5dd1201d67c6@pengutronix.de>
 <179638565405.3146.5813472222670938710@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179638565405.3146.5813472222670938710@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 13:00, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] This patch adds a new refusal path to ksz9477_hsr_join()
>    (drivers/net/dsa/microchip/ksz9477.c:1959-1965).
The above looks like material for a follow-up to me, not blocking
this series.

@Oleksij: please note that you are expected to handle/reply to
sashiko nipa comments.

/P
