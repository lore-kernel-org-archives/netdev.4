Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383153;
	b=cTyfhyTZ6ErG4YVNroMKa2IWJfUBpTsdBOCwjz6GsQOHagOfoOYY12zML0Uqtc7TOweT
	 w6C9Ks6DH4g1h4IA8Q1FyrClfcp/zWkKpjsk80bgYYGx41EzIOuKz3LJhOtE0xPDpx6Wt
	 4KaOUYoysbfMB4pH6EkG5GHRuBYc0d7rUuIeS3o45VuYwnOGS6BxDzNMylv8Z2tOAQ/LS
	 RsB3nlbOtuPd2EEKOsgbvA2hezmOd536atyvqRjq0j5j6/M+B90jfmRVx8sJ2Rhd81gEp
	 CLAx4BoE4AAAxcoqQE7xB/qILlvLSsMcjn1/nl5hNRcRSfI5YcPd++i1B++qMmjx+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383153;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
	b=vYzYZGdWsyFRCVqEJcPIjbvU8j95WWIxcmlGGMNq5dJ5KenWXL+2kwoW6Uwo0dLdwDzY
	 VygreLUh4WLiwolSNmza/mq2fSbMO+C3bMth1+xN79vquqdx3mDmad91YwHCNIQmwlR5q
	 nQeaeQfhffH/tj6hrFp0kvywZu1gbJrXj2t/prCpfvSnhKGSUqyh/BSXj1eLlG0v7385b
	 xeBgRN+nw2fJD96ZPtfxzqeOi/dIWakKFyfy/VDyhfYQnMy/Qb3KpMYZl76DZu/Mt2fGW
	 DSzUoLjpFbR4FGUX5tD9Yg3FPWyXch22fT19PoXLAQ1L4sGP+zdeJZ4u4YjAJ3c98rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iiNlSliV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZavDfzAk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027C6606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 11:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iiNlSliV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZavDfzAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796383151;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
	b=iiNlSliVTs8XKYtrp2bqQSio7tXGhGvZ7ywwddnmzBsNCOU+MWCgYlaxVwYyaVy6GKupe9
	TnWAfxPio4+ducCUQqViLOs9Ppg2A/SE8beRVgZoLm/16OQjNCU+1PVOeAuu+4zSgiUtPk
	EGN/fcfo7o97rKGHFQiJELMqEYGmflo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-UBR5i_N0MBWrCH3kpFtSDA-1; Fri, 4 Dec 2026 11:19:10 +0000
X-MC-Unique: UBR5i_N0MBWrCH3kpFtSDA-1
X-Mimecast-MFC-AGG-ID: UBR5i_N0MBWrCH3kpFtSDA_1796383149
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a7c864000eso638517f8f.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 03:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796383149; x=1796987949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
        b=ZavDfzAkCmdpi5ZBDc27r1bEwLTwgykuk1IxTjeO5iYfBR3z0a+ozU/N0dW6dqJJQD
         i5lBXCNUYJE8E+S3vdFYONpNhQS2jddhww/nxKvbu2GZyjzrGMBcexlxzg3flGBCT9yA
         WTus9Dxos7bK2sQBOILESxfBtOXm5E2Cd3gobhwyJVznn8Z/mxQTOgLwreaZW/m/6Xrl
         HDmC7xivbVvyhqx4p3EYGAB3kEc3k/brnsuDQFHN5GluYfCvFaH2wnHaYYqZc3qtbn2f
         F64tyzBRbsGh1K1oa7HV9rmBGSJwovEUZJOEWMtY8Fy1z6sNCy4WQu3/OQaP+UkMzEKm
         HQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383149; x=1796987949;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ttbBtF0s4PMcKBYjlmC82gxeNCwEAFg5NmLi84hpELw=;
        b=jEEnZV0U4VQ1Npf8HOL1gbnEEzj6qm//xWBvMEzJ/5rYrQrU1QEWuUCKeRfJRE+tWd
         XdSWahs/7G22QqeunZ7a6t0gr1wCRoi6HUc4r21cQ7vGVXTc0tyZTL9Zx9QU89EAUxRc
         0cLSgSJ2BQY8w8MtZald0o/I8j1uLOpoT7X2qtpD65JBwSsEeBn/BKviLM88dOpuIg/S
         X0qYfWDtes1AWTK3uq8o5Zrown2HwIhuLV4bdBzclq8qWGZ2MC181689VZJ+ubhJScP0
         VogsvBTDiS8b7BwAAqwWasnZTdexiIev1Z1RTsgsK+V9i7u253H75xucSwN+3xtxEz2L
         JSUA==
X-Forwarded-Encrypted: i=1; AL+hErHrKNRuRAEZo9HajUX/np5yhGChXW2Yd9Pvr09YEau1osjQUYi5Ulh4CKdZdptnSrSwHercNNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8T950X87Sl3GbTI9GDH3Z2bak28bQV69VZHzCopq6uo9u7MUYi
	Xx798aYYHDjjTWAnXTfCLCk982KuZXUb8/PIEkgn5F8wMMB99EJEAhnSodPzCiZsdLFxPL+Zhn0
	3SCkwqCKUPyRX7OofMM7oRwH+ayKzkJQ++2C/M0mWuSkHp2DSgqSg6vpyKH+FQlKYCw==
X-Gm-Gg: AZFdTZdpnjhVj6e7fdBxemn9zSLaQfTh4qoJNQOgbYzHLTjOnhK5EgDkOeF5dp3i6dQ
	WxSi5KjxtWZLFvremaciaUOx/g34K0RfEfVNO1QFjB/8qnrsMBIzrbFj1k4h0JWgSIpAespKGHr
	pncfYmsd15uei1tKYLI2n8JXdggrAVlf6FdE7HQV1DS51Rjg9uUkCKYIfMByByVb5QjNkEPY2wL
	vv/PfF77mq4J2f5pFO20Pvv6yZklobO1wor+iXHwL+WlZck749RmapDIt54Tom552CyPrD6BaKV
	4E4P/lpBkemfeHejtODIE9vgRh+zW9mNzdlbwSpgd8AelDUiCNpABqp/TwJpB78ZF0zGMBzFMiK
	K/McG11wzJKb75fRilAT3Fb+WWksjHoCCLeNgk76dsc802nQU7MeI0L3bBAA/Qg/wLx5tm7bm2D
	xVCYrGuGs4a1w/Ta9AL2g7XfLJ8zRmhLYtmthAp2T1mSc=
X-Received: by 2002:a05:6000:4616:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4d1ea1d5ca1mr3022329f8f.45.1796383149139;
        Fri, 04 Dec 2026 03:19:09 -0800 (PST)
X-Received: by 2002:a05:6000:4616:b0:4a7:e4c7:2775 with SMTP id ffacd0b85a97d-4d1ea1d5ca1mr3022274f8f.45.1796383148651;
        Fri, 04 Dec 2026 03:19:08 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm4699434f8f.23.2026.12.04.03.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:19:08 -0800 (PST)
Message-ID: <31bc4b3f-5ffc-4a31-861a-48e00051a0e0@redhat.com>
Date: Fri, 4 Dec 2026 12:19:07 +0100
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
Subject: Re: [PATCH net] net/sched: sch_choke: fix skb leak on packet ring
 wrap
To: Junyoung Jang <graypanda.inzag@gmail.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Gwanhyun Lee <gwanhyunlee@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126141137.1261866-1-graypanda.inzag@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126141137.1261866-1-graypanda.inzag@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 15:11, Junyoung Jang wrote:
> diff --git a/net/sched/sch_choke.c b/net/sched/sch_choke.c
> index 73d3e673dc7b..92d4f29acf57 100644
> --- a/net/sched/sch_choke.c
> +++ b/net/sched/sch_choke.c
> @@ -268,7 +268,7 @@ static int choke_enqueue(struct sk_buff *skb, struct Qdisc *sch,
>   	}
>   
>   	/* Admit new packet */
> -	if (sch->q.qlen < q->limit) {
> +	if (sch->q.qlen < q->limit && choke_len(q) < q->tab_mask) {

Sashiko noted the above causes a behavior change:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126141137.1261866-1-graypanda.inzag@gmail.com

and I think we should avoid it.

/P
