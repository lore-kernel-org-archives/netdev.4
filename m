Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236363;
	b=bOuTJI7Fk+1GWCOVmRIDiCoj7lNPfwjca6zk9r/uukGvMXaaBFWqfx8ueYlsfH4D8ree
	 qRn3CJ5vUxb7abVYyaO/+FX4tQlJvUPzLnYEZ+Gh6vYKg0dCvlYhc8y1XJ9Da8xMwl5Da
	 +pSsXXPuh3OU1pFuP8GNRN7vIBFqifr3F0+ydG7Il/t3hEdf7wTva4V40+twGtDX8rOCw
	 OdjC31sm9MJbiXMudKGiCOAbHNnp2T+jdIdK7fU8dkLBEVLbLV5D6mKQquI5NJ8rY9FHx
	 J8+w/yMu3e1DZPueNkSq36umEGyZVIoRypHK6y+UcwhXkL5ZAgiBBFMAgsdjTOls/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
	b=epCCi3k8a36aLs3Fwdcwu0wMm/YfiiRxTGdXDOPUlzOoHSXZWbTcFkm+HPLqV5zoWTYI
	 +1Xvh4glmwlIJARLVDkz84zmwS3MlHizOixuYDK0/qi7fyVP46uBe9VMQfWr4QUqD0UZI
	 R4BRYEkOIk7wUem6FD3UuYqr39he57nUdPEne8Gm5TNhlMEkVvvM7vncq0g5AO8wZmmAc
	 evtCbVmFDDozlgqisjyI1AFPVBlI8gxzzTwF6zRQ1cbSUek8JNe2ikmt7brmrs9f04Etr
	 GQsYAyCwnItemTYCTrJMJAGMMzUQhe62Cyh3EuD6/5sH/EQoofPG1G734alEh87CGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F752606A687
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 18:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F752606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEl19HjL
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-3869c1275bdso3573289eec.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 10:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796236361; x=1796841161; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=uEl19HjLJiJl1CZTGesnZyC47dImcyR7bqXrFNzZx6fS1vcvsWe3BktXjw6yamwVn3
         nOmTzDQRsrQzCWkArWs7ZO5u1fgjK7CtcASWQiyhqAbsf1ubY8dl19NORt/OGWjALDfW
         Urfrew8zJXr5nylmgwFMDEqRsn7pgmiGy9W4K6d+zrBauxM+xli7pRjlXZIQHMkeLDwL
         bhZPkvpTu0Ho2tjnvxxnQXWUe/IVMP3wwiuII46nEr2hSdfQhsiYacWUrNL5rFn4np3Z
         nZ5oplm2eJ0Yv8df813zBWgKHpQBJO8BC2pirH51HunYnb9ZGZvyRUwr8iiWi6aGFlYN
         KnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236361; x=1796841161;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3m6THyJRLcUa/j449nps/Q2LwKGCqjXdkT27RyugEAs=;
        b=dA3gddPbme0VJkrusvwMPjwHH50YYrFCNdEqfPv4+ZzZ/6c5yJn3ERyvka0H8AV52I
         YfVIaVr9+E4xzLZbZbBwkQTf/OhldHPrsd692MpLPBU4BPVoH8a0iB1fNaaNrsLwRCza
         3BAjZvDEg3yOXpYmjyBLFj1nxGhpi9XchtcWJhPD0ja3RJ3zWZiWun3Y6P7Nj5VjfEXB
         3p+lEhYXQbXWdZWw/niNbgh24IJbmm/om6dJ2VEcG0HPhbHgb47l4gfJIcYYhc83a7Om
         J5TgbMxYb/oGTXVk+IFoZ3QSRzbggX3bkK9ycIjKXr/kdO4B1OxA4m6iGcdHKEvadqAS
         iW7g==
X-Gm-Message-State: APuU4Z/K5VXbfH1xoQg+1FZjJhlp1QzMnHtZoUbB7oL/h9gRoirgTftn
	077mKseO8LyRe8447s8nhm7AktOdyW+EpvuMA+ldEo2Yn+KzKX3bL4CG
X-Gm-Gg: AZFdTZfC0CG9+LreBwNGXXkkNic4n2d6FAUisixfJgTRZG42Y8k2T+I64/XesMA7An6
	UayTlfJPIS6QTF/tKal7BHaf2VL/FbMsWAeMGiVNOE5sLPX8Q0ZZjC7YGXYFzuhZ2xPHn7Nbd9x
	+qGvEK/biit9iahev5tzAWBhxAxJMkjBsLNKbgDXOdh5Tz/uatGjONPcWMEpWjk/udAdgCFXCPk
	u/Zv+8YQKNCzAxUMHODSkV+yrAprGmyCIF0xc+vhHui7KIJ0abCfctERaGJTK1GQ/oxwOxQmejm
	2uOU2CLYg8TCtFDmfn3qZupzPo/y5O+nNG8HvqJVGUw4wjXn8IB3xdwdvKZ7wAImxRWYRRbOQXK
	6odiv/+Vh8Gt4I1sxjy3QIKYULIgevjKPBwZolltg0qa1ThUjDI9l9nlRnstwqzE56VemtcLp2q
	gyAXpW06oJsbmOzMtTLy6g/9YlUn4+a7mPERSbnsSycYRr1h32QReebN9L+xtNyZFu9RG3yt6qk
	dDoqInMCXH/jIhLCKTI1HQf7Sr3xiDTuwKf6hkcRjqbO3lZHIW1hjkOuMzlJvpMx3aBZH1ASLnR
	nQ0UG/eTSMgbXwvqZwP1bQ==
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr31143557eec.4.1796236361030;
        Wed, 02 Dec 2026 10:32:41 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6c::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm126643630eec.6.2026.12.02.10.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:32:40 -0800 (PST)
Date: Wed, 2 Dec 2026 10:32:37 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, sdf@fomichev.me, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
Message-ID: <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
 <87bj75zanl.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87bj75zanl.fsf@all.your.base.are.belong.to.us>

On 12/01, Björn Töpel wrote:
> Stanislav Fomichev <sdf.kernel@gmail.com> writes:
> 
> > From: Stanislav Fomichev <sdf@fomichev.me>
> >
> > Recently added iperf throughput runs (918696-924166) have not been stable:
> >
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> 
> 
> Nice getting RR stats in! Curious; the kperf copy runs, are they as
> stable as the devmem runs now?
> 
> For the series:
> Reviewed-by: Björn Töpel <bjorn@kernel.org>

Thanks for the review! For the last 3 runs (936648 936169 935688),
the copy runs look more stable:

# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.663}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":84.432}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":83.966}

Zerocopy not so much:
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.633}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":66.293}
# # ktap-metric-json: {"goal":"higher","name":"throughput","value":78.66}

And zerocopy being slower than the copy is something that needs to
be fixed anyway. Zerocopy needs a kernel fix
(https://github.com/facebookexperimental/kperf/pull/46) and a host
setup (which I'm gonna follow up separately).
