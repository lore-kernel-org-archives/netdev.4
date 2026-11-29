Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963628;
	b=UQTmCa6cEvY5TMSz/MIRE/su0h0QkLzhmSqLhN2XtjJvyXxvFvssa37QmHl7wZpU3d9U
	 XOXBTUhq0l6sMo5s2fipXf1HiqOAdQlGXNAkLmRG0iJIbRvMFpAb60Qp8UobGlUf77gDM
	 EJNyQ4KpXzjdAHYUpx+k8MA28sCJqX45vbQSx61rBBlbVkvCsNkcDsBfZDJe4LRGMrCVP
	 RYZoWpJCL4qhoo195dCWQWhFllC5UWAt10YWEQ5eqS3/vTzJoDhf2T+Y64NNSgOOBWG59
	 75PLsthQFvJ0QLsNOzwzD/jUHBIKGxiSic6VA+wyw5jflBnZPnJDumzuJT+nKfAVWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KJkvQXzH5fhdlTHFyRfGJqxs6mm9yxsw9K5Mk8HJOxI=;
	b=dMOBEqdLhWOLYx0qrH61lfGnzFrrKwc97ZD1qZxr0zu82xQ4a1M/E9nIt9XIK/l0Npg2
	 RmPd7lnWyYhEj04z/K8Ai20FfH/+wy7+o+TEKFthJz0NPndSz9AM1yl1IwJpddnUT/8DG
	 Q+XD15DbO3eMSk5OiS342Kkq1f3zz6iZLycndeNEz0B1oJTEtPd+BUG/5ypWNsibHoElY
	 VVWanH00uymXamPqL5W67zfpTvKYjubD6wZwPhDOKIA+rc309Ljd1HyhMpWWfw9Z4g8zr
	 0u2z3odeLoGfjQeiHf/Fx30kNw/Pjc8g4GV02CzpcKHJd0xjsYLIFYsPlRWi1keskTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jfwTtOlc;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4193F606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 14:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4193F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jfwTtOlc
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so1094202985a.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 06:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795963627; x=1796568427; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJkvQXzH5fhdlTHFyRfGJqxs6mm9yxsw9K5Mk8HJOxI=;
        b=jfwTtOlcGzw8G2Mv4hr8UUbgQD7cc41frDcmj/uGTFAJX5VcFHbaBpcALnH53q/Jyr
         0w4jaS4UB0UWnHbdvkcSt3CpK4uPngtS0QmvRzg+o+knB0BLN1HPJEc6nGbVOg5h+m/o
         4QQ3+1SiapxRJyT/odBV2jNoJS8tUw9IN+WeLC/8WjV8VOeIZ6wIkS561HL5L5OuANit
         JiBTkgPfFOrddfcruhZLL9uan8D8c7IPbvr7SuKV6iOfblK87qQ3jZmLFlyGXSnHQzYz
         Jr8oBnRlHM6BTP/o8ADMIOAvtrIw8PKMc6wnhupAJteKqdSwYcf7fUR7gjYtw3A4+xWN
         ZGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963627; x=1796568427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJkvQXzH5fhdlTHFyRfGJqxs6mm9yxsw9K5Mk8HJOxI=;
        b=keSmAHt35RZooupL+psc5dTgjKctav/4k48YM5bAaR1SRmJJQtHLBrpkLxvYTtKeQL
         eznTkpJhqbkRf4/SCvc9ieL4hWAlqamtod1Jc8qBC4K0nucxzAQTtnB+Z8D/9M0ecGsg
         G1X6ouJ+HdI/s5Keidym55uSpcVtsqOrYywoTHiSAo4Gf1lpwhAg9DHkuLz76tcVSMoU
         UE14PJuieq81dKeBa9kM8Eub4nxoAzc4dzw6NaEWjIVSpo4Gx0xFmor+uM8wRDhcBN6n
         /CAqyIMAuFwfbYr+4014PvlfMPS2qSh+Mv4zYnGnxzSmHSaqQlyEvO8vZRo+FEONdQp+
         Wuag==
X-Gm-Message-State: APuU4Z+MzJ3B2DGBerhxnUrkj+CysoyZjCiP0FFqrFXmAqGKnNNAGTko
	5lI6BzeWpqofCV0o6zSWDFwy7C/4GCDVEEJBpbhYE4YzimaiJtBY8x+FYlxie8qI6cbAAhPpB7L
	sf7XakFuD5Q==
X-Received: from qkcbb21-n2.prod.google.com ([2002:a05:620a:6e95:20b0:93f:13fb:98ca])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:46ac:b0:944:3c5:ffd8
 with SMTP id af79cd13be357-949ba9f610emr6125061485a.35.1795963626881; Sun, 29
 Nov 2026 06:47:06 -0800 (PST)
Date: Sun, 29 Nov 2026 09:47:06 -0500
In-Reply-To: <BN8PR06MB6177F1B73B4D37AC2315B428A4462@BN8PR06MB6177.namprd06.prod.outlook.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <BN8PR06MB6177F1B73B4D37AC2315B428A4462@BN8PR06MB6177.namprd06.prod.outlook.com>
Message-ID: <willemb.9699de25f430@google.com>
Subject: Re: [PATCH] net: cxgb3: complete the cleanup operations on error paths
From: willemb@google.com
To: b.lane130@outlook.com, bharat@chelsio.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, Bruce Lane <b.lane130@outlook.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

b.lane130@ wrote:
> From: Bruce Lane <b.lane130@outlook.com>

> If sysfs_create_group() fails, the error path lacks some
> cleanup operations to release sources. Add corresponding
> cleanup functions under out_close_led label.

> Signed-off-by: Bruce Lane <b.lane130@outlook.com>

Please specify the target tree ([PATCH net] or [PATCH net-next], with a  
Fixes tag if targeting net), answer the sinfo query on how this was  
discovered and tested, and address the Sashiko High finding regarding the  
init_one() teardown ordering after register_netdev().

--

pw-bot: cr
