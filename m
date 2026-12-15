Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298902;
	b=jzEvuS7MMizuQLo2qNqV/6zJ9QdQ7SB5VIvPxcjUHmJ1MeIDgQKqhpEoPVCfPAsrJRWH
	 KgsstltId3riJfLVDLFdqCbHWqElrtn6sc7zgFDmcvHqArNk8COkbXkx7oSgr4hMcXUz4
	 8Jjtq15yLp3MtgtD7lQft0wNcY2rxB5aH8MTeQngxWU7mAzItEAIsfsv6+CgFf4W4zoBo
	 v6JrDo5/tqU+HKmGI9b5zbOPAE7pkuFEc/3HunWUihFUcHNiJjXW8gujHHIxatKyUICcu
	 e6xVq+dlrDcvofeuIRh5+OeltRA7ysi1sf6mpTHWzw/w0FjAdcfNyyoXur55KT/lC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rRqbawhXcYctXo8ZAiCgSQ6zddrzdlHn31ZeNDgD6nU=;
	b=eCZtNUxg8XMm7U+7SmoGW1f7IazQpXaxxIbEgtxgAyuuCe4lmmnaKYdSdLZUGnjbIQyM
	 7duCJVztncecxAoiTd4s56Fn2j0r23/leiH5jP4PoNGf0ls1mdt4w+aFN1qTvs5eAHuUm
	 4aw8UJNvqSSUPL2zCNkO9IYrXYaaEtsxg47cxcxgDBJ4xpksO/GbZIrCJvrsVef66mpuO
	 wuz+FNFJ+OAv/HRwnZyn6TN8leHFw93Un2Pjbtw/tPmuXTetjB/y5zguGn0Fujk5OY0li
	 WG6x/y/0f26doVNRtEMT0NNA7MdeOLs4DpF6/X/tSkppoxsTEf7Q+pj4MXHxCe6CYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=TKWsgfSZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CdJgmEeh;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9714B606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 01:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9714B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=TKWsgfSZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CdJgmEeh
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id DD6871D000DC
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:41:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 20:41:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797298900; x=1797385300; bh=rRqbawhXcY
	ctXo8ZAiCgSQ6zddrzdlHn31ZeNDgD6nU=; b=TKWsgfSZYGgtTk2fON7/X6KUNO
	mHGoF53PTR20D8CFdt00WjN8oVusOQjvdVRI2CSpEi2aXqGRavEvLGrbqWEnlMfK
	WkjwUXtXWNSeMT6/PYzIiLEJrWlGImQuJj1PZqZ/73B6j3g6CpWphQ7K5VAc2cbx
	qxZh5Stunz9xd6zqitKjozJ2OVL6YD4ad7kXnEXpF4tXNF24rZtqAkPePQcpoeoF
	grUUSyjarLTzWGuMTxZZurvdbjmc5D7fNegNP8B1Yh6aaGwu8nLaZ342DOcPPqV/
	kQFq9b/u2eUud1781S8b+Idb3t/B7XG462O3CX4XLrILd+2zhJWBulsWqxEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797298900; x=1797385300; bh=rRqbawhXcYctXo8ZAiCgSQ6zddrzdlHn31Z
	eNDgD6nU=; b=CdJgmEehMoop1MDqULxkDCPLaoWb0i1DmZ/MYrVjSDWwL/41yLc
	Vlfmd7JGx4tZ9cHY9rDH3R7Fj58vicerqpLEWfDepF+YDC3nmNi4OrDNNt6BVWjP
	L+RoPSR9+B4GMMMC5HZuprF+cUSdTUWUWOa3LQqKCyROGtpuNOffpcNI71WOVQWD
	3gQpKo3bfIb8/TYtpDMHGwXCP4QEyANilsqGH82b2rkPaweKoWcrlyCn4bli1X0I
	OZK1hdPa0d5lZADsW0IW7KT+NL6xxgTxunVTZZ2MgWpOwCE2mAz0vOo+Hu5EEmpE
	Jg06xeV6Y9GwDukeEdeeMFie/lKfae9iojA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797298900; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:CI/f5Zmwi4jBQ27ZhodAEpivOaD876S5LKA7hYNT6Oxd7+D
	pdNAkuAOJyEDcCCyhj6nwwJSHM+NsHY6kUyHxFBz6WnWP2UZa3mgnrkL/TrrxBAE
	xInjSQtdodv455FtuQiII/ZEYLqiS+0T8D1/egpS/dKR+UbS+dBq8km3oSqE/f9n
	HloKmnEKKhyRdzg+V6hcmyJf7kbfFgMo7rX6rYOBTN6tQ48q2EIfZ3e392qe0EJm
	glbfKeLL/i1qVRIF9MtVHv+VI33cNonaK6KKsoXTaTffu3WgCgPZxtEvINJCQA5T
	2X3KoMmKNAQaSAz85LNZNEJ1xYcBsDDZ0sAV0FQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7YmT/tpgfBvPIECIBSsN4/PxW9Q9SyTdH6tWoy87W3Y=:URyWNbD8ZDSXHlgefMLdnsSowQZFvFhu8L14PreUOec=;
X-ME-Sender: <xms:1Joga6736wlXJ6rRdFv2yv1HTWligfoj2veVeDX3hBpMXORKBGQOyQ>
    <xme:1Joga6yvk41Z2j8t-PJzPpO8LjcbHoweMeRkrLsbonun3-ROAZvO3JXTNosEqNFbt
    j6DsPFaBxwq0mLxYtaPVa8dC3yYvYJvPj-EeVWDZMAdlhTfjQgBydko>
X-ME-Received: <xmr:1JogaxznWLVaMs8Z0siKV-1a4llcC0fiyXIpjBIXqkOMyWmbcaARz5EjjWJtKyLa57QSW9b4ytzvC4cdfuM>
X-ME-Proxy-Cause: dmFkZTGWAlRJTNJk4oXVtHftFZlLLIk9y8K0O3CKa/3hhOVzC7s5qVIUFXjAmoyV77ZyWK
    vUYpM4l5PXPO3L5BYJLRIqClwDwU4WxdtN8Hlgobwn4oq8yrpu8XECYPoA9H30HG1QI9wm
    Z+b8M3KOO/jSpxhIg3fGd19AfO8B3JnkHKoyvGlphnYBWZkIo3ZZ6W0IcL4MJOsnYkxyNI
    PHVE/Bu+ceFoYHCauD5WiAbewJNlvwB2BOvRP9cczgnqxSN5ffbQKVzcPxPGwTpFe7OzBn
    SpJoH2wC40ICAlBg7/W/1DXlK4ghgUhVTY28YAL/eE77njBYGLWFqpeqUARHTMGPmDerOo
    XKyOO0M3LoNxQWH56HuRF8zZTd0IlmsGUNGYcRQImbkkyVGxzJK6X30KcLO7PAOxfxkcau
    Rv9sLoRvuzyV9b6J6HFnk6ZnnuTmqi6KpQZg6vR6OKLv1FuyPNKryexLA84egGlAOCI/Ti
    Za+LK5sBNF+8+Ku6Wbn+KwwJAeE6P89fmdMOYVNXsjRiUh2mTmlcEnmdEBtxuA6C2M+SjL
    Mxi2aoBsRVELLt5vTjVliBLmNtPd8//+Vdp/Gp9k21FNLcBRpDlVSNnKZlQ5e5+QlXuZDD
    NTQvXKQm1B2OgtF9C0y09mAb38WMM8P+f02jBEEopbsn+r52mg5rUH+6oCkA
X-ME-Proxy: <xmx:1Jogayy57vHECFTqsX7_fmmgNzNDnS33MKSKAU89ab1tt7yeGm38fg>
    <xmx:1Joga7YcqI6k_iVBLG2bFff0y4_snn3kcr9X-FN9Ro5OS0hLfYb8Gw>
    <xmx:1JogazUXJBf-6gtEsIhPcxX4Vc-3YSfvYTgXMCtUlbZeoW4Yx3ONNg>
    <xmx:1Joga5jHTPjg4tfNIQM1_N73KQIL_rFwbyFNGAW7qHUVqDetwfv9uw>
    <xmx:1Joga2PhsCWY52xl12oCrlJhUgSqC-nrXsX1E1pp0RyxVk96eolg5_uC>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 20:41:40 -0500 (EST)
Date: Mon, 14 Dec 2026 17:41:39 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Pavel Begunkov <asml.silence@gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: make iou-zcrx area size
 configurable
Message-ID: <ayCaltaz4nnDnJDA@devvm8761.dkl0.facebook.com>
References: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
 <CAHS8izM2ogt7fSJL9Sqaea+=yCt7qSqWq6LRBhRBFBTZG7mJqA@mail.gmail.com>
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
In-Reply-To: <CAHS8izM2ogt7fSJL9Sqaea+=yCt7qSqWq6LRBhRBFBTZG7mJqA@mail.gmail.com>

On Thu, Dec 10, 2026 at 01:51:58PM -0800, Mina Almasry wrote:
> On Tue, 08 Dec 2026 10:08:59 -0800, Juanlu Herrero wrote:
> > diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> > index 91b025a8771e1..06a9bf8581ad6 100644
> > --- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> > +++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> > @@ -59,7 +60,7 @@ struct t_io_uring_zcrx_ifq_reg {
> >  };
> >
> >  static long page_size;
> > -#define AREA_SIZE (8192 * page_size)
> > +#define AREA_SIZE (cfg_area_pages * page_size)
> 
> Doesn't this break setup_zcrx() for non-power-of-two -a values?
> 
> Capping rq_entries (e.g. at 32768) and rounding it up to a power of two in
> setup_zcrx() before calling get_refill_ring_size() should avoid both the
> -EINVAL on non-power-of-two counts and the oversized refill ring allocation for
> large areas (and avoids 32-bit overflow when rounding up).

Ahh good call and thanks, I see also that sashiko has raised some issues too. I
will incorporate the fixes in v3.

-- 
Juanlu Herrero
