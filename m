Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391491;
	b=1KvjvCkInufJlSTlqLAyupGDErgUKC3AZig/YvTWojl5MXCo4bTlqiQLk28vPAOhJ/wu
	 qlLuRVCoT7OYKqJMWDnMSI4eqp7G/tHVe3+CLifvL2onB01b8FXCS6ewbV301/WMq+aZH
	 3LK5741YOoNAuhdCBYuEOqqb6xS5sHzFAsO4daVWoI8HffIq+AqInWxYuVwzd4u0j3XR1
	 L0UuspXWL1tJtkEkLOOI3AR/fzBUTofBAfl2eCThccKzKMdIcj4pYBQBX/eSlZn42FKv5
	 DqfKcBTmCzkwr/bs6Ha7IHw0kbmzEayCMcWujwuBPnGfK7NYbvWJ3GNLpN/YIrlT1Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
	b=3mm1UmRCLSJtd9TRO6T+QPgkg3fr7o6NquucslK3nbDNfyEj8nmMcJaU73DvwCqfW/Q0
	 KJl/72p4Abq/7ZUBc29bwsFKAiJUgwUMVL+O7lyuyEvWHo9ZY5ssZbMGZUAAo+KvwDmxz
	 +f8fOyqEJDfcw8MvoHnuzWY9YkI3/vv4qSrxlEDX64LrBBUPOUHD3czLCwEwz8fp4w9uA
	 BCici//hMF6n4Prb3lxO5Cry1OE/Jjl4IhJ69HwWzDqh5lqusTOzabVvDfyIXMsW8fvPd
	 M9tMU4SNxDgQ2HjF0lsCmffrvE61jN2hNUQhFnDyrV5XNGWswnWoTUn4ajc9oxzP6pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IkVVPueV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF340606A33C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF340606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IkVVPueV
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so14506671fa.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391489; cv=none;
        d=google.com; s=arc-20260327;
        b=Dad2wX4bv5Jyh6DdEGQDE6xmVUihLM9ww3kHohtbEohwpNAF8k8jAgo4ZEJgcVtc9y
         Mh6AwG+KJlmcRoY9vpLc4++rNt71hCy3mmtnk8K+BWU/og3fZGNyIQrh78b+T8QzbJP4
         dKj/3wBxspM7eONnvsbL33HlGQd2bascEmpykjf0+pJ/cjUu6ZgSt6KP3RRO8c+uaSK0
         ZPp+nBgmFUCygmD5uCyOto89dmwapp8kEudvkq7+h1PuiwZGExDgEuRxUAJgye799h7Z
         PIqLNbtXRkCOj4SZh8rANYiycREb/FXB90h1+NvOKz/alJ5eXmL8HQDw1clm85cgSBH7
         /RfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        fh=BwknoFP6j9bBnAnkBVkMgBL8TurP2ukIueWkL5LwgE4=;
        b=mtEO/x5T39PS5UERU+HJDN7By936uRxaLECGbsdPdVPSp/IQ+k4A/PXk/SYmFBBytM
         ahXVHysBmteFdpgeW5oZNq2fsI9Qg2FFaJ2Bt7JjOwOX1OT05HokIzGXraecqYR8Ao4F
         HGTMXaX2F3eBQ2oETqYcIe1cMM3bkwNPAOpN1HYSHgbms1Bd0/9fwt0BHKAiVg1V7rUN
         xfLkuVGgSGTpIfnfCnvpkm+TsUhJIexeu6zzQcUYCaXGnaDUJC4/ziQ0Quv82dAL9vNf
         a7Z/vmcDdULyZs1c6qEjQbiEuHhozHmZDD/uoqJgAH/8aD3Bx0YlkPcIGddiklPl4NR4
         HaNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797391489; x=1797996289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        b=IkVVPueVlV50CesC8gGBQPi9w0uuZ3svb6PLV0+Ef87eqlXSqAT4Yslvwss3yrC5Ly
         Xr+v3aAs386XDd9Ofpr95N2EmshzZB3q7OuptehiU+k9U6nF8KqF8EL+9nUWN0qxfCqX
         2npzXi/zpFuk/VlJy1bpUsv+2kUY2SA2d2bcpAqkRdIIOKX/tDSylzPNXCYeQTJGeCjC
         Cz4hmhO7/TCiGq9znk8UYwsbsieBS0tPVhFx+EQrhDY7GOUsa2utSXx28GxK+BkhaUkB
         vU8dwubpE4en1lseSob+f0grbugbixKsIVa3r1CX8poD218tvd1ywQGP4tSnXCi5gB6r
         5U9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391489; x=1797996289;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XELWAMQakvowfKnS3DHxl1aZDhz8l7D1CuQ3qcVtOCo=;
        b=iMURVdHBNqh/SMGov6cqhaacXPBz6w5BhuipMqwIc3o/HWX6zoFnjd5EZm/8jV4Zv5
         cRkDd8j36HN2AA6TTEdR+ooFirH+VCZe6/Pb/zwmssbri6xYE51nxi9AO2Y+28TTeISF
         DCOed7R/lZjOEy+re9F5m7JdFCi3Z2efMzv2o8cknjeyGrOGpc5YzaDjWtM6ihSoemVK
         YQ4dqYp3Wk9Yc1w486hN7L45v4S+aDqO8MzA9wRVjAhKn28GbxqbE4aSWGG6wYsXS7HG
         jXBDqQQ1QN4Yfog9++RWc78uJ0D7ulVIi+s37cSe4PHMNKDbk8MjV42ABTQiZcHZUiRq
         j/ow==
X-Gm-Message-State: AB4q+uFsu4WZzBWYbEnCRJPZ7qOp2omqc+GcCoi6yvBUe3ACjhX2oi6q
	2nFd+Dpn8e/dc7hyoGQXyCVPhuMEo4Rr7z8/nVLi3S7dtA6VEJca0aMZqdTuUNWiM9W5cGf4K6R
	UVd8iuOxl4OQiJyYSPLLNVst6DsGsKkKndJTACUEu
X-Gm-Gg: AZFdTZco9Gq/k0gxMUP2Eq69Q0henzgS0Z60YWseaybX4pYXyQcaltE1Wa7CNFp1wUD
	ZN5tbOt32f5g8MQNswRtVPK2lot64zHYNPcizrHziHoPOwHdt3zDLTJxu3EvTKlCyb74oiiBuMb
	3bS5UdBCe23y9Y7HH9mg+PEDk8aWBM9hvZXTxg0LVawrbWKRDM8pTW0P/UCKLQM10hvgA3gPXF3
	ciPLvHlPYVRsaazO8DFhJ0kj+Vmid1PR3iWfoh6WO+VIX4wLJAYsOAn43AewlegcqZUrZm0+nck
	KokxDg1Uz8av82oK4Wd2RmtqAkJgCOg9t30ITpY4Q/6JFhrFQidWG+Vg/CHf+86QNIMBJK/7zhS
	/2yDcPA8IywVPzwLVhv7L6GHBGcY7bx5Hd1ujZgqj17YMmiCSL8k/zICPcMkozD2ubzGSPLS0Sn
	p0cd5LHFBjsHoAFlVFtb2KHgxoikwW0iomVrbsCKJi2sdkm8EJaOC3Ks5uBeOpms+ui46XMTnK6
	yWVgOwnGU9UYHjqGXJXkpT62V4Q4DfGH5wyBA==
X-Received: by 2002:a05:6512:304e:b0:5c3:8fd0:4b1d with SMTP id
 2adb3069b0e04-5c54dd2a39dmr162456e87.31.1797391488495; Tue, 15 Dec 2026
 19:24:48 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090759.1214-1-chenaibing@cmss.chinamobile.com> <willemb.373cf8fe91856@google.com>
In-Reply-To: <willemb.373cf8fe91856@google.com>
From: Willem de Bruijn <willemb@google.com>
Date: Tue, 15 Dec 2026 22:24:11 -0500
X-Gm-Features: Aa3M54oEgd2OVw8EwAAUnWBbzIMh-f8-6QxVtcH65v5ecnArPTGztuMJU3ztqlA
Message-ID: <CA+FuTSdgBiOzv3PF4M+XB=aBYFGzMuEB-Jzg8d4VoWE=2seLWQ@mail.gmail.com>
Subject: Re: [PATCH net v9] net/rds: check the loopback address directly
To: Aibing Chen <chenaibing@cmss.chinamobile.com>, 
	Allison Henderson <achender@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:19=E2=80=AFPM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Aibing Chen wrote:
> > __rds_conn_create() decides whether a connection is loopback by calling
> > rds_trans_get_preferred() with the destination address.  That runs from
> > the rdma_cm handler path, where cma_ib_req_handler() already holds
> > handler_mutex, so the check ends up locking the probe id's own
> > handler_mutex, a different instance of the lock class that is already
> > held, or takes rds_trans_sem under handler_mutex.  Lockdep reports thes=
e
> > as recursive and circular locking, but neither is a real deadlock since
> > the probe id is private.
>
> Since this is a false positive lockdep warning only and given the stable
> backport warning below the --- this is more suitable for net-next esp.
> this late in the cycle. Applying it there.

But that does not apply. Can you retarget to net-next, or let me know
if and then why this should go to stable.

pw-bot: cr
