Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865091;
	b=Vx5ymYd38qVsVFzXGKSIjld1yOL1HyR6JsAqse56m5zXseuSNEWfSkC9E/4w6yGMlunl
	 DP6aXsFUdDRrAVf9OIeaYMEmEKhGvPfgOyt+YuC5B/Auz0Xq6tJBPpawjlSDfrfsTlcxC
	 jnygcVWc/6YZxVDWwiGuiJ7q4j1vCEIMwj6VisFfLGgjKZuqXxztifVrvoyhqYPW10ujd
	 qXSvHdnEECuFgGUWRprWLs+AjHwBolox5I51qIwl2frymITvG4ncmi/Y7k3L6RDr3ezmr
	 TbSFBYtuN1oWVDIsUlk0RDqDIdia8BSzFHQsKgKpijkB+uIUJwSRtf85shW0izT15lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MVzFDbpeXW9eS6/6dsbiOZTNNBq054gZqQCV/YIpIYM=;
	b=WUg++J+tTZtFX8Y/4A1k6B7AM/Iwvp10M067gdaPpjLpdpe2JVgbp/yyp275vayzGLTl
	 U/0CQVcZOuKubhbHx0uuAWAa0+zxfoamdXhEuzGk4yzUHEuhzzRHo5Uk6aGpSz0qjVjcX
	 Z2xZ6oW4nh8Ifj73hrNSeh7/0Fg2Tmqyk3X3gc2rD2CLwGFcPvl+hkZVN1ISEasvEpHyM
	 tm3YF9dDldqWHlL0VWxNr7vdqiWLMhIaxG6rxrxxDRrmhFZtRuOsmtn+VLjIBt7ktuq7n
	 LbhwtJsraykwQ8BEg8mUQFHa9snw8PuARDkuyjyyHL/6G7ewmmPYYXv6ok325XLwhrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW2eDf2+;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E024A606A333
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 14:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E024A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FW2eDf2+
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f52b18e6d0so20587405ad.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865090; x=1798469890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MVzFDbpeXW9eS6/6dsbiOZTNNBq054gZqQCV/YIpIYM=;
        b=FW2eDf2+rsYcBBC+MR96zVpdxhV4KpYK5yumEoe95SVxTfELGHQDSpBF7e/TOg6Of0
         SU1Afcs4rH7/DH8QyiagqOKxoI0y/Zfd6syq6g5p4QtrklktwntHTKK/HIl9/k8omp+t
         8o+z5BxG1+Sfsr5vIhUbrJkzon2Z9AOVDHrin4py9zJ++JkKnC+KIG3h3mZkGSqKSk3Y
         EOytk1vpfRuG3myGbe06dXACGRC5HrDWEwuUjsUa4CnvyeSrzruEHghDc38HJkhxfRMB
         dTxz1jGne8Xnea9CnqDwh7bIGeCLbidjFXRrTsrRzI368OO/Q1+KRvhQy0s/35N7PRVH
         gyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865090; x=1798469890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MVzFDbpeXW9eS6/6dsbiOZTNNBq054gZqQCV/YIpIYM=;
        b=iGqtx9HRmq8TPGtO7aNqUHrlNfSsyHarZ/F8h6gBpd//6JYxJNsUjIm47Fb9DR/enX
         zfAOewY0hN2YOLAW1k5KQd+DoME0uhsEVeNzqFkn6lmkMoHDpsZVGe3eM1xcYwIdqMdo
         mwTJq2lh5qK1tzHvlJUeaNoznFsmCcpDeaEebOev6vVzmTykLWkwKBsAh+x7Veh+0045
         LKX993/Eg8mTVB9ed3gSOuyexiuOAN18EYaVLql0Iy3hB+t4a4Hk4i7KwsxUdNkb/Ysq
         TpJoOrzjGmvuwT51dQ6NzIBzBBULcuHhMQlaLyEk6P9U1ydI6sPoDW2TlcJ+OM75H/yI
         rKRQ==
X-Forwarded-Encrypted: i=1; AL+hErHQKurvQEUSjx8wd/BtRHIgmuk8NYwYJEGtXZYMLHjotknxi+Z1h6aX+GK36e/MBOvjutdKsvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCGdgy3D3nuybfbzUU8wQNQPFxUj1rc1krMJN5ejAh8zLTgYcQ
	agfCFLF674JU9c44fJY4V+X2ROQKSZqZvhB6CbZMRzCwqItaSpryShktwNY9G7jDIU4=
X-Gm-Gg: AZFdTZfdCfU7Ly1Sj3Ex87ruZ0chRaAO017sRtpn+hsRmLCyJF2XzguSoY/iak/nmnG
	8ovBY6ASW2h0ArIxUKk3RAOYWJckjKAkgRZQp7AVV2y5fL2aZuOiGfFZjgG8vzR3Sp7HYq8kOWw
	f/tLNHCRyzwoewlmmM6yBLhpO4i1lmP8AyCjtSCt8i35iqNZCloQAek51IzExvcbuB0JNaskCSD
	2arLav4Dvct+kWqYsQM4dxFPVSPM/byXjzU4Puz8xgZCj0THLfJtydVa71z4LMB2bme18IPu+X+
	ry4/sEhEHXyh5wR0cUleT/bdWmN/j+pDgfsagMw4KTET6ilwJormk5k3M0mbLnC/SQyWoN8U/L7
	W0uAkiz8U8I7zfxfavdSMPLXiUPWhAjp0oJYjqBSbSasBtz2CN61ZxIoBZ57N5+LICyfXVHYsY6
	2rmSNlAJg37YwaDYJnRDWzbDYHz97l8GWab0+/TQ+JF2inyfxdDw95pqZZkCVshAKWWdWXvFyMf
	9RAr695h4+ghEiEvGoH8uLvIQDjxb8cXv2hXetP98gfG+KL8eCm7svOVcBNJ3wGaMbsUi9DYS9e
	sSP4RhV1zNZN1mBPradkGd69XLrWmk+I7yFpgFOILPEfw1LOpOLlGk0CMoFn/rfpcLfeyKuE5m+
	cmBvkKwXIRdvnCCo662cbhWfs7VpHedrIx2+pip1PyEWrjnCzpRDO8B4=
X-Received: by 2002:a17:902:e544:b0:2f7:2ec9:b3f4 with SMTP id d9443c01a7336-2f72ec9b483mr27687605ad.20.1797865090084;
        Mon, 21 Dec 2026 06:58:10 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm48628905ad.9.2026.12.21.06.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:58:09 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de
Cc: linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v2 0/1] lapb: fix slab-use-after-free in sock_def_write_space
Date: Mon, 21 Dec 2026 23:57:50 +0900
Message-ID: <20261221145751.504-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221143411.1737-1-sid753855@gmail.com>
References: <20261221143411.1737-1-sid753855@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v2:
 - Rebased onto net-next main (73726e7bf8e, 2026-12-20)
 - Dropped patch 2/2 (x25_sendmsg NULL deref): already fixed in net-next
 - Reproduced on net-next HEAD (7.4.0-rc7+, build #47)

Found with AI assistance, reproduced on net-next HEAD 73726e7bf8e
(Makefile 7.4.0-rc7+) with KASAN enabled in QEMU.
Reproducer available privately on request.

When X.25 sends data through LAPB, lapb_kick() places the original
skb (carrying a sock_wfree destructor) in the LAPB ack_queue while
transmitting a copy.  If the socket is closed before the LAPB
acknowledgment arrives, lapb_frames_acked() frees the skb, invoking
sock_wfree() -> sock_def_write_space() on the already-freed
socket_alloc in sock_inode_cache.

KASAN report (trimmed, net-next 73726e7bf8e, build #47):

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x85/0x100
  Read of size 8 at addr ffff888100456108 by task swapper/0/0
  Call Trace:
   sock_def_write_space <- sock_wfree <- lapb_frames_acked
   <- lapb_data_input <- lapb_data_received <- lapbeth_rcv
  Allocated by: sock_alloc_inode
  Freed by: sock_free_inode -> rcu_core

Fix: orphan skbs in lapb_data_request() before queueing.

Hyeonwoo So (1):
  lapb: orphan skbs in lapb_data_request to prevent UAF

 net/lapb/lapb_iface.c | 7 +++++++
 1 file changed, 7 insertions(+)

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0
