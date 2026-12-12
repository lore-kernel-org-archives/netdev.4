Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797064184;
	b=QS+ClHIVB9f/TqnVF++kTna8lhBZxHZUApLNtW89yvqbI7N0Bw1I5GR5iCSg/xk0WFqE
	 a3WuhcT6TrFWx+jrj2tl0bqZF9xkzZ+dCZ9qH2UX3PCsfAPOJSjWotUt7TtsmMPhjQ7SW
	 yuz5qqiUwdocUn+pBfznMWjVMdUhlVMwxk5zosdTCZ02DBuGTONcUUQFkY+z42fsf4xX0
	 DfCf/TkkxikxN7a3sHVspbufFgXZsLuyWb8VAtVOk960iLOFUrgBdPKaPwUlgZOz7z8T7
	 Oz8T0ZTrLpWK2VWDFh2+3i75tDxhoNixu9YoJtXupGm/9252pflklZ47nAa25aN5qKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=ZkxnxG0dAiNjnL7YxI56Xzz3ngHzS3eRfXPvunh7QsWfxpWvCxrFDp7NvoBCrPD9h1rs
	 BX9bhv3+sDPPJrAAE0vVedB6HEoobrXlYEZhbX+m3WKGMyXpUR2ENdSC/648h/f1kUY6C
	 ZpZSp1swf5FFTdvSZoAk1KV3CGZjTiZW9eoyzIPDKqGmJno8akHFOKCqNqyziF7zBpjsg
	 GNheLaGIGMmjOlvT2gFFuTRbjnL65zyC2wdzNEZb8TuizCNHKtAjjpOLw4R9F1rXsBUUf
	 l/1qEHp+UhBQ5975oyQSPOriTMRnWJIQ7FYDy2HDfLy/PwwbUg311endc2Hayr+wzYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31CC606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so2101369d50.2
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=GMfus0yb/UJQW97mmwmL7WN3cJPHK6zxVVHCrl+r6SbYjIcjSt/npUNEYLnfq02ocH
         gWQW1wAecM1WCt/70BB9jjPDSGKOKJ5ryVjbpm1WWBnF2oQPP6sPVOEewS2JsYJmyQmV
         Js9xWb0s0HrZkPTJ5RgnidIiL/xZzVv3E85yKaH1evlbDrg3c55f3ALrXR69+SkagCjN
         nt2YFwhm1zBIBl32pLydGHRIuYpb5ZLWOKVb4N95n8h289mbkGJdtlMZaUpOIXgO1jwo
         swrwjWABgC0VynDtXk93vvJDEN64E+dYglUftVP6UOe3UMgl1qJdCSZnqDUbHZ25xG2d
         KPGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=fepikmfeYTi+xD1ceuffe6bQDaiJ7mZ3eGbbhdJewvg=;
        b=Fv/1fLaam0nmwPK6yt/DOCimTCDrcxO840T0Qjf+VoKaAZ5+uEsrgDSB71lXH+Jd+2
         QBBzY4auEcao6sbX8HjA1aM38SptGegfD5j1OxDuXfg3DWQvVj23bs3oOHS/bDzGCe6e
         jkHGsX+1QRfbEhL0fxEHUR7n0rZUV+2vieRcPtwr4/68P8xHzF5Mn4ldOBUAnNC2jnQ4
         FIHQezOUl/3JAAYYyNPTEOb5BFoSxr2JCoEYQVVZ3VQtBr33BFsnEbJJ9nq63Yd6QQTs
         ek6voCtNXHsxjpLNsH2rGJM7AHUPZs7BvmlHrPBR4pwVPqUYFBeZk7xT+c7x4pjR6A4j
         ju3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=G/wQ8CilGv7prd/xkI0Hqxa8MOcJzMNuJLNLgnVbFloz7SXGSAC6o8ZXi+PNOiugMw
         h/3HwKtVtaUZHmM9gZXC2Ujbjlyh7dZtC0MKGKUXTLtpubNmxB7TxgGGPL5BbeA6GGYT
         NVJUMgAZU4ufYROJb3+9F7nHyQzscZtoa/cWhtpEqDXgi6sdRzF3enP3vhT4YWAjyC3z
         cdS6UwRkNI40BAl3eTT+JLVuP4lS95sAFJXdqOdP2bdgI3f1h/AJhX+RNkKjH3scSvtQ
         l/sKoIhFrCkJYFMnIsPFl+9/UBIKDVQuxBUUDhEMPfqgiqBKw1jmqvNy8BBNAg5Dagc3
         H9Dg==
X-Forwarded-Encrypted: i=1; AL+hErFsyHsPGvvcKuvvtDWHmQGEqzC02fPtGq4K0PjPvPYvIXN5LMv2TkV9uwQen8WauuuWoNKa8ME=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0WIdfWuFbt1uqK8Hh4cEnZBqsnev8cyXXUNP2TuhT87Xn88q5
	ViVWAP23O+80QpjSELYMj9rOunH2sPFVFBsmaFEDNi47fMkSZOUz8e0LN3KY7j3I4CeEmquFErb
	fI/wOdaCOvl2Y2hYmZVsWNGD5+JgGeN+nsDTEjybyuQ==
X-Gm-Gg: AZFdTZeaIsZx7X6RPu2/wM0FtTo4hzlEbblXzKoR0aIOlOSDMSZ74S1uQUH7S+aXmfI
	9S6v6rI+wXoEBXdiIgoi6PXgEp3eSAHDMziWVYPjH9n9kVVMLpovpsRuvf6NMqlgkgfpxtASvjU
	88n6jCHyNsilAjY1Lg+PgQ3fpCK6gNfY3uiUm6UJsPfumY/u75j9l3ebbdTGE5awKV9zbDkhbvi
	1AumoZD4JP1rIVEhsB4w0w18UQlDXTOsHqvlvMJu55SsABA6Tr844DtFJBrQAC0xhJIWe4ONyqY
	WprQ/pcHLdv2oW+5u9srfIGGMYC8KQDEDAVqvQZu7YiJMdBNRZ/rRUucdqxb0AHDofQ3YEKmV5r
	sOlyeTrn5/8QeHT1huEtVx5AirK2SdxDmM7ZxEN793bGSdvEpkfkwJM1dUs2gutRGJVf+sS4mlE
	0KkHxi9rxu0nVfWgS+OXKYQ5DoCPr6OKizqW2l24ku5xOrWwGQusnh0TOk2HJkH94l3cBvkqW5X
	JvCkQACAoc1V0g2LpgUnvu4bb1Eg2DbvXVB
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
