Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974568;
	b=WWWB9MnELBUEf3diwciCB3tGR97mWGwuDL600M38XyLVfJJhoo13FajEseEZO7VaOGjm
	 LX8IS/710JUy4Q9jTVk1pZ/baxc6zzQH9wcBRdmibM+KA3liqT4cn1AvuyI2X6ML6MJAa
	 Gyf86iz+zwT1vqNNZFwjzvm6T9Vv+6qIbQJ4IqnbGqIoNYUH3WqBhGLfItpyeKRsbd67R
	 egvTursjXePSGJ+9gNnZ/MEc9TdW/5YwKZBfUgOJ1y6QiFSB4IPtebEFA4zn/RU2K2AQA
	 DNICPY95UeHhNQNrRAEXaYme9Lss5ZtzuxQe0R8s0KHU7OHidQj2xUB/koQ9D64qqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
	b=yOu/xn69Q5m9UxsxUxNVuETa60HAToNQjZLScryRzdor2Vbjs9DdxHIBbanQuPT6VrmJ
	 oiCrU1OLRncATO7iSimO4AyWa1bzIGDQ9iSK2W8k02RJADFcLITrvw5vi6xBcoKo3GhBV
	 4GYnsU0Ee7tY141ry1QW0xmw2ZX6gkMJ65HbV5LsYuShS3EYBn0uez4XrRN6Y9v57hb2T
	 mYA/bXNolCrLHrJ7Fx+0n1Bh9zYmamXyshBx60jvKivBdBeboJcvVS1UabPgdj5ASs1U5
	 ya5C9jlQdosYAQMwMljurnRG60CxbDaVZgU4L29AFxhN7BZfG8dBHtsR44NeQoUJ3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="geIDD4/t";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB92606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB92606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geIDD4/t
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94caa6bc4d1so129940985a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974567; x=1798579367; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
        b=geIDD4/tqY0DOuVbxhLu/MKzfDoh+bK3AWPsj2Dm2UE/5fJivlbl9OHev3GkUDmQYa
         aT41QGMfmOrJT6Ot1nWr2rhkv4n/R83KBPFvVUpaogQgvlbNSB9fWO2hwK1Ye0kmWUnr
         aM8Ag+yKI+kXadVn4lPUhbIl4VsM/5pulI984jD4y8MTFWAiiVCacRukd2LMoSZ5ycoX
         lJLvfNx8+l8IipZ1I2ouR6kD+qBW4sglBDvP7X367An4NS4VwLhqRiueh5uVtboBJMn+
         knhZb1eln8jxDB6obWJ5s2BHHqucUfXgn+x2O/1j0P4J6uNvqluVInv2qOYvP7sYJ3m3
         9PZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974567; x=1798579367;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
        b=CYFCtEqc3zA/SpG56+NntdoaVo7uvHZeua1jCahG1UKS3kOMO3DBtKsJ4xXaSIQiQE
         VyUDLEvp/pnsI5OPwgVOzXUwriTge1aE4WjZU9R8we67ovUf79WUDnw4zUG8rME7YLIu
         KEol9Nr3eW5r2X1/JaYTrvV++jJtqkvsp/00/iMa+TOWxU2BdZ6NacJRf5JO/iMiIqA5
         Y4u+mX8p1x0XXz8FL7wfdcAJ+rRNCVw1kVa5tXRnE5UeodhFq2kXLSo25K5UAmO+Itwd
         lLu3lcsUANRpZwIyA1zEoQCqCBnL4CRLcAR3kMdNheuAniBRwawjJh2uGCzoJvRiBLH1
         WjhA==
X-Gm-Message-State: AB4q+uHtsefE5wfFCRIQCsgZXwE/un8DkxqOYBezpBuaI7dnzUDPu8sG
	NZqnLtnTXYjYmomPwN1+mZ9seha5WI3FRsPbpTwrf7nyh2DNxKK7gRcP
X-Gm-Gg: AZFdTZcC6MBVxDBdkXdloqp6G/BCW4pDcbmz9odjVVFW0ltyf+6NxDH42/qoxaMi1np
	OugLNS+5aOCDr1FDQGvN12Iegzl9qBDEkB5jhHsTNitaoVz4YUVkaf8Q0L1wK3Q2P12caaI+h/f
	Tvfh+GmkLEP4rchDfkMGnrVx+iTaEcDVnZthvhSP2vGms8qbMUjSAvRUI+2C7OhuGrI8ePZcNfS
	kNuOrg/iBlN1oZ7+rmJTekleC/qAdhjGPSy+JsXWZm8n4qffUUSL46cSrhEkGKoDaCs2wRN+5Hc
	4YOZ1+OXI3XMtXGE/u4fxrsg72WwY6mA07ySzghdMs7HZx4XAaFCmEp2KwufWhuhyYYyCId9PHg
	LIPMr9YG6wkvUe5+DLH7BEWkUgDWeMYAX46Yj3wP+UWGrAuwoseRI0ciH/vOTymP6S9hyvlVXCg
	pR2u8sONodujVJtj3w7Fwh+BXwsWl9GP7beoJTyiEAfJ5xeDtXIBPUwWj0w2qpzEJElxfgtxJiw
	EkKzuDFIuE2d3c6sYKeAaw4d7Kfn3MzAZHCcEeCCktOsJxEQmzLvG4VqXtbS/w3vxZCPmiPyHGc
	Yibm7qdCuxQ6TA1IxF92lI+UKyNTDp8z4dpr
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr705349285a.66.1797974567014;
        Tue, 22 Dec 2026 13:22:47 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdb9sm885063985a.6.2026.12.22.13.22.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:22:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:22:45 -0500
Message-Id: <DNRKSGGGC92G.JFR3M6ABMLZN@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 12/14] idpf: psp: add psp work and tx key
 insertion completion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-13-stani@google.com>
In-Reply-To: <20261216102331.1525250-13-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP work and the completion of the asynchronous TX key
> insertion requests:
> - Add the PSP work on the PSP workqueue, allocated the first time PSP
>   is negotiated and destroyed by idpf_psp_free() on remove, which sends
>   the queued deletion requests. A request that couldn't be sent, e.g.
>   because no mailbox transaction was free, is sent again after
>   IDPF_PSP_RETRY_MSEC: the PSP work is a delayed work. It is cancelled
>   during a reset.
> - Introduce VIRTCHNL2_OP_PSP_INSERT_KEYS (561) and
>   struct virtchnl2_psp_insert_keys_response.
> - Add struct idpf_psp_insert_req, the context of an insertion request,
>   which holds a reference on its keys: it binds the response callback
>   to the keys the request was sent for. At most one request is in
>   flight.
> - Implement idpf_psp_tx_key_inserted(), which publishes the SA index
>   of an inserted key, and idpf_psp_tx_key_failed(). A key deleted
>   while its insertion was pending gets its SA index deleted.
> - libie calls the response callback of a request once, after the
>   reply or the timeout, except on shutdown: idpf_psp_quiesce(), called
>   after libie_ctlq_xn_shutdown() in idpf_vc_core_deinit(), fails the
>   request in flight and drops the delete queue. It also stops queueing
>   deletions until the next core init, under del_lock: the mailbox task
>   still runs, e.g. for late replies, and a deletion queued after the
>   SADB flush of the reset could delete the SA index of a new key. libie
>   only checks the timeouts in the mailbox task: a timer runs it once the
>   request timed out, so that a lost reply in mailbox interrupt mode
>   doesn't block the insertions.
> - The SA indexes of late replies, passed by libie to
>   idpf_recv_event_msg(), are queued for deletion, unless a reset or
>   remove is in progress, which flushes the SADB.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |   4 +
>  drivers/net/ethernet/intel/idpf/idpf_main.c   |   2 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 238 +++++++++++++++++-
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  39 ++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  57 ++++-
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   3 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
>  include/linux/net/intel/virtchnl2.h           |  16 ++
>  9 files changed, 372 insertions(+), 6 deletions(-)
>
