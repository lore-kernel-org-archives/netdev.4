Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408488;
	b=xJ803yLi0anJge1HOvjG+m1f8Qci7DnH6CPbayLAViLwCLbAY0Nwo2n6MLFycghzwtgm
	 7tuYQlUkLeiQvkTnKeEGHqfmL9eU57YITMsAt5fVKF2rgaaZ5R9mJED2h4QYd3WmrjAu1
	 iinM5FyqBhOOdxwghtj0Klm15M+LXbbiTwJxhk+TjujROhO3vvwiecIflaW/vU/0GqE1Q
	 1T+ljl1ZlfldijrRbbbgT0vipn9gPmf1jAE8wOTNM+ataa5LE00SK2O3Nx9ycuEpDxs+D
	 wqLPNZuVruaNXMLt/axY/VX32T+kLlamLRHV33AXwzscZWz5dQGPd+38gWBz2Dec8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
	b=s6heEBRGj9NJjhHyCvEN08pEY4d/94lUQ2pya+8tSpBGLEuGWNzsZhG4CXrBrLgjq0ub
	 AqdrUhmIEL5JgZroP2cnE58CRQ1l8yUwcN0FoW0eqTStPAPAhwt7Uj8ZAf+l+HuAI6c5K
	 smcIgNZlxVvgSbK+05KFQoxNiC3HqdZJJnFB8y2SDlKJJBr53yACcl0bjXqpDBqDFtCT+
	 67gLqX/0sk2SMp+025DUmtV4erjWoL892sEYMj5l77qhIZqjTyAd/h1Uxds4DsV4C9xIr
	 78wtn3/YVImcTL/pOyow4StLpEUKN/PajPzwk7DDTWpXt/KNBPdZAvUrn7oSC0pyOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+4mzqzg;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15876606A689
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15876606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+4mzqzg
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so2208518eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408487; x=1797013287; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=S+4mzqzgh0hJ25XYlGltYLpk3XsuxWjyZVDFie2ERqS4zumJJcns8g3Qm6WYIRFCfH
         52Hq0qqL1fzTkCkmV7tCZrTeMnpEg4To5xJ3Hf0Lx68rZhSQ5e26lN8yv5bkQkngdwsU
         C9NkoZG58GSAZ7US/aqacYe811XxL1ofGUMCM2N0dkW0ahRisZmpl3Ctccholj5+Xafj
         6AftDkU1BXiaxP+Cx+TxOlqSSDfK0xpmFsNscNtJirJmO/bRmaRT7t4x36JNVHMlrnJO
         HJm4MmGmuo8B/bSHCxat/YfiO5UGMtAZDAUXsXEvrYo7c3IgVf8S8b+gsFisxl2F0O7g
         h1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408487; x=1797013287;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=wZrFmFuZwWoLJGQhi1BWg36XwSj6eBcwhysIV4+gF2YxRtLzdTPJEEOlwEP4G+Q8Ez
         fsr2Ed3wh1aAU5Dy6/2d9AapbMXkze0AEjbe9a7IPWVXBtcTsAy5CDoU1/wKwPBFpOXX
         4+4qSeESAKWr8aT1m/10FdqLA63pM545coBFaW0SWRTTE5qPdx+uJxwNyjWVrd32ZrXP
         pxELAXEBMbug0+4stYIErPPjNDYNvduJjxxN5psOYBCOV6ojGPVxxlar0a/0Fgb4jYD5
         bD4lpCNRUETy2aFpj0LC+Mcv3DkhOOAzo+O0lVvkNQBKWl9aix3fePyFnziIU1xfYSPc
         yDsQ==
X-Forwarded-Encrypted: i=1; AL+hErFlSFM9m0Z7D5CuESjbjQhQ0A6mrrtQXHjzMhWFZ9vwmifrxUQjr/GrPgdhIkmSc55gw1kN1ZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiklcdPnP/uG8lkf6RrZwvkV0h8a2U2eqkAa7FhPZ6ZMz/+/q1
	r1nNnd36a1m7koLGOUBq2MkejrF2CkR7htSqZkeAoRVSAPSATtPtvc88E24vx5fndOYcrvEcEuM
	oBg==
X-Received: from dycrt20.prod.google.com ([2002:a05:693c:2d94:b0:387:4e93:f418])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:106:b0:384:d59d:199c
 with SMTP id 5a478bee46e88-38751fc30d4mr2559300eec.1.1796408486922; Fri, 04
 Dec 2026 10:21:26 -0800 (PST)
Date: Fri,  4 Dec 2026 18:20:35 +0000
In-Reply-To: <20261204182035.364657-1-elkin@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204182035.364657-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204182035.364657-3-elkin@google.com>
Subject: [PATCH net v2 2/2] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>
Cc: Simon Horman <horms@kernel.org>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	irogers@google.com, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

nfp_ccm_mbox_skb_return() casts skb->cb to struct nfp_ccm_mbox_cmsg_cb,
frees skb via dev_kfree_skb_any() when cb->err is non-zero, and then
reads cb->err from the freed skb to return it.

Read cb->err into a local variable before freeing skb.

This issue was found while trying out new Clang static analysis checks for
kernel bug classes. The finding was triaged and fixed, and this commit
description was drafted with the help of AI, then verified by code
inspection and compile-tested against linux-next (not reproduced and not
runtime-tested on hardware).

Fixes: d3e4dfe060cc ("nfp: add support for sending control messages via mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/net/ethernet/netronome/nfp/ccm_mbox.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
index 86d2569ff176..a6e20606b1b1 100644
--- a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
+++ b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
@@ -420,10 +420,11 @@ static void nfp_ccm_mbox_run_queue_unlock(struct nfp_net *nn)
 static int nfp_ccm_mbox_skb_return(struct sk_buff *skb)
 {
 	struct nfp_ccm_mbox_cmsg_cb *cb = (void *)skb->cb;
+	int err = cb->err;
 
-	if (cb->err)
+	if (err)
 		dev_kfree_skb_any(skb);
-	return cb->err;
+	return err;
 }
 
 /* If wait timed out but the command is already in progress we have
-- 
2.56.1.987.g2ec0ab4260-goog

