Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723435;
	b=q/KbxeTIedLXfmY+YwOndXFkG6NlYGG9qyvA4KvnsHr8wLcnh2YnN7cM+uHaJX5iBlfp
	 BxbRFJAwWHynDBf+X6Nb5f6hOMHL5ccWpSxjoH4I8Zr3m4yM0x07lT4tfGSmOmLTPGJOl
	 fCiRgGSf2hz1g/N+6dMthH93PiOUMnHUWXDpFfLF1L8YUJwH1xjRU4UHdSGRU5ubkD9wo
	 eVnxX9/abXGz/m8Vwu4Xzyo5iMJmt8eCYrR12tzRPyIw9b/AOpui3W5saLxlAwrwYwfwu
	 GMx4vjRTMsM9t23Fu++qkb03S+AzSNHY8vM51KlypDlCz0nxeahhgJgMO9hgetZj0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723435;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
	b=NMsKYxFPEq75pIofAPiQSrShF0SHZ9GOt4GA9qNN8VI2pUSJ5fa7fGjPu3JhW3fOT9iI
	 p/XEdq5ZUxko2uPes5jDx9uGB6pkHKO5RJ2HFfzM/gLWPEjUF5CDW4gzym1rBJxR99kpn
	 PCbcVQ99OTD0/4SPdx4YV4urNvKtbKNmkSjvXOIdI5NSD1HZNrOmOsWbQFFeCZDESCyua
	 VGxTWYHm9qsivr0AdWDdWsDMJRiKCXnDFMq0fjNmm/7/GZ6tZVYLoQhUVrwh016u9omuU
	 Qj39JCp2xvKCuMXqLaeuaXT0bUVwtrBIB/yrJXXIp0ylqIegNqTbaAKAdFzpsPhXZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gRwY9zsF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=byIttBft;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F191606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F191606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gRwY9zsF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=byIttBft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796723434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
	b=gRwY9zsFOJ6D30cYRVOJ0j0K3Appnwy8AFWBQahy6zvqwEumqTKMKfZdNdSQkGtWDNcrgy
	vr8fKCkw/h1DmX7+rXUvScYtquXxUCr+OYtehG1L6lsum1BVuCYD1PiBhopL1kLLkmz8ab
	cds47nXLor+GgJHjJesdPsLF81xqaEs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-rTEDqB0SOcy02o9CLnD15w-1; Tue, 8 Dec 2026 09:50:31 +0000
X-MC-Unique: rTEDqB0SOcy02o9CLnD15w-1
X-Mimecast-MFC-AGG-ID: rTEDqB0SOcy02o9CLnD15w_1796723430
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so2718595f8f.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 01:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796723430; x=1797328230; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
        b=byIttBftlkEXsBHcdOKm3wI1DVbzJ6qV+f5z933Q1bi148qSCg1E54LkbhOmUQCjyR
         nkRXcp0aaBsgajBEfqMkp0yuHxRkarpTSE3kpm/4Qmb8oc2P2CeWkuumlblAUKvXOtWF
         o4slitsHKeGoY52q1V+woNyeY4fyWUhebDVf42nS9/sJQTnSMM3zgSeY4FcvUwJlXFOk
         UkV3PyEcxFCicPSE/YUiPhJLtZpBmc0nDDR6HyqjMzN+W+/saU/Mr+qu/pgFuTJYMiQj
         l7V9zYfsGnN0YNggQugtlV6Me9XlA0QbjnI/sBDd+l7JKZ2gEIR0Hy6NaS1IqRTArsFZ
         Ewgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723430; x=1797328230;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
        b=NI6bIr8ni+BHdtzNjmFhdPQQX0QBZH7slNrNg5wl9/TBNmN4K/EwBZBjC10TZ2baRW
         YJEhSgJeDL+D2n8yYO70Y+nztIZZYFvtkH0eYA3Tefy8zUwxIX29X/YHtCERm/seo0w6
         vh++/BkPu9uWDV8yZZELLrJM3JQISYraD6r1cvSSvFmyK/B7bNB2vTjQQnKMicHDLTh3
         qeT64zWDxpyCGZu2MsDg1VJL5uWe5s9myM96Ms23B0Bu03Zz6E2tCExFyx9T6hYzIxHE
         1jRyCByjRGGMdHCU6XSE5yNsUhUul0hEgIvKEdF0NAh2/F/eAxyeoyd8ft5PyuODP8uF
         cyTQ==
X-Forwarded-Encrypted: i=1; AL+hErHCsAmfOsBPa6Sn6rlZ3+EZPLxCad8ShPB+eNhfhFr6sZdxZOfAbZR0HdPGuVRbOR40KavEPcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLwOPWGyCclsVf9Jsf2QT13McdKmooRk2YWiWYPZkdGiZBR6cR
	dxwHyykpMkJaqWjwEGg7ALoLqdGIAsd5PjAtljOKyPqQkEju12ASYZocinjUXwk0YesXcqB0VoM
	O4ATAZQpKu6S4pajWae2++OspN6Cv2BisaiQmwCwAs0ferQTtpCdkg1qDVA==
X-Gm-Gg: AZFdTZe9F4jxkZx/HnLeT4UDO/er3rPqXTmrm01FkgkRIIzrXi8i+0iuT7sSYcd3OJ7
	FbNCkMkujAoFUfXoQIIP2oNwUb1MHpre3f2Nd8kFX3plnVbjHp5zZNJT/VPeQ8OQ5gw1Y7nQJ4+
	rrE1pB+8yi5KcRjgJrmwNGXx7gO8kbgIaoONNDogdU8pLaz6yaFEx/EZ2UQ1Lv6+qlFaltcQ0kx
	aUUSez2ILAt0wmkcaKUj6MvwJuMpCVbJAYyVaE4wLo96lV7v3uWR687RSMqfkAhoHQePQFhdExL
	kYH8smR8yKsynQLwcW6peDbG5CeRgGfil8PJDpE/9nm0V8gxZuxA7lHZQ2Fi6IvUMgzYbq19ZfS
	EhPrWwGX4XvikQ2Uv+Mh8+xPQWLp444bXOst+Avr7
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr18008097f8f.33.1796723429792;
        Tue, 08 Dec 2026 01:50:29 -0800 (PST)
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr18008035f8f.33.1796723429072;
        Tue, 08 Dec 2026 01:50:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28752374f8f.28.2026.12.08.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:50:28 -0800 (PST)
Date: Tue, 8 Dec 2026 04:50:26 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261208044922-mutt-send-email-mst@kernel.org>
References: <20261208033649-mutt-send-email-mst@kernel.org>
 <OS3PR01MB10251077C22F2287F08708116E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OS3PR01MB10251077C22F2287F08708116E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>

On Tue, Dec 08, 2026 at 09:29:54AM +0000, Jiaming Fan wrote:
> On Tue, Dec 08, 2026 at 03:37:38AM -0500, Michael S. Tsirkin wrote:
> > > ... but the batching mode
> > > should not turn a dropped packet into a dead queue.
> >
> > Why not? It might make debugging easier.
> 
> Sure, but isn't XDP batching just an optimization?
> 
>  - non-batched path: drop the packet
>  - XDP batched path: retry indefinitely
> 
> Why should the error handling semantics depend on whether sndbuf is
> unlimited?
> 

Maybe it shouldn't. If the change is rephrased as "make batch and non
batch consistent" then i guess it sounds ok.
Pls post, I'll review.

-- 
MST
