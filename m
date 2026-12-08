Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753939;
	b=xrc8QLPAcrIFhg33kd0/BOgtZj9MnEkOCukyTnqsr76F8wgkg8j4YDDYoggvZFzgK09m
	 +xhlfAJ94o97HfOv2cWaPFBHn7wJjo7eRASIWG1mtmdeHewDCNNGpdQySuagLdj4a4gDX
	 C3DeXIBZ8sX8ttqcFi9UPcbGbCb7y+lOhlJ+Hpm23TKdk6n11tC7UTW+V94M+k1wk4Xai
	 l6DYGnzolZaI1adlGPH/abb5XOH2XEK2m4+GOXPuuuIY9E61+159DfatvDz90zXjRNMHw
	 O1o8AzXfEs/4keaWpSkEJbf0EJxtpz9X/PZce/LYS909qE2qQumY14g3SaDzuMD6A0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
	b=DP7LA/INGPV2yUwQPeMl81J6ts287l+ZK3+iM2bXjAoZZ29dFoAdWlOuVRF8rVWjnLsN
	 7lRkzkAWv9/E+05chU0a1MteH0cCIykFsa0t59wP/1hIGvum3kbETnF0qli3kwk3MJYt1
	 x3aS466y939uLngrnbKh45hzKOZVVBoCJqNTg3AluVIIx/iCNN84ISx6/LgtCa8LHQ1VU
	 YmTJ6YV39A9I443HVOfKE1ZQ8JPT8Nwhrz6nPr+pZ+O+Su+Eo6uNElmKTLek+IzdI12xY
	 516Ixen5ddhf5yvZsigc0qH5xZFNG9dMAZHl0A3EcL9cGwIP7em/+jybqM4Qmlnygjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GH9YrE3P;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9818F606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9818F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GH9YrE3P
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so130860c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753939; x=1797358739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
        b=GH9YrE3PIwbYeKJ7I8F9k5FyY4c2e3to5rzEe/KFiuwCJMX0jYx2aIpX9DoRjaK9D5
         zVBDM7BCJecDYo4ePurauLyKebwBIwR4GvMNc9orhldbffH6l/z3L+FMoI2+hleaaZVI
         rgP/XzmewL7VqbI5NW3khzTscWomfotr9Lbw4dpishkgcrBOEVPVwl1eLHSb+8PELWHt
         wwntlKx+3ZtNKxmqr28PwLR6Gz+6H9/BODn0eJ94nflEwqNEFRJtXvW9FA/lbGThd1Dx
         KHZJZGo9gq1C7ZTISgYWUFd82vVt3ZSU7ntQBQVLDZHzyTqsp55fyonAhXUow4u76AIY
         ZC9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753939; x=1797358739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aNfTwZAm/pJYSWr+S7sun52vIifc2bKKzx3tCJXCxxQ=;
        b=J59YHnCAK9/ohbnzKPs1JKoGAXAnWfAbBRX5hj0fDp9B04tk3sZh878awT70kTqjgu
         3V8ABOUWPnE8qhhomDZ5WzeEtnuORDJjzSPDarKLQwj64l9kIXw0MFjaMiu8nVYbyTjB
         lc8D3AInGhCCnvUvtbFaIzTzi/vfI1QQ8BiI1hHsMQYwPOuCTJ/0LAaXnl0QVxjK/8ME
         zxVQymEpvfCnd7siHE+KEg9N3OKi6SvnFLgOcr+XGUctl32PG1VGu3fPkGWbJD/KYM08
         lUrkWA/Pp47bP85zuKQppckNIvepAqPL94nplz4/6XvGsNOZd/pDNyoLdl/3LQZ6VtlE
         M/+A==
X-Forwarded-Encrypted: i=1; AL+hErEL6shi0nspDQDmAxEKJJzrqTbncbFspGMZAL/diAYq0HAH0dMThxjQ0+8ZqKloSZBOH4rFRpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yhtV7U9OPTcWSS/r/ej+ngQx+m/HdbgLw4TTEqrFUrEYSKtL1
	R57p7Oae0RbwgqzDrli3DP+fYGTDcUybqpZgAijkngf9Wlrf2j2xWu+V
X-Gm-Gg: AZFdTZdTX/0/InW1j1CUYd1K2yLbwg5Mh58AA17MhdhxMiL4dFjKO7f5UBGUMF0o8kh
	f1/sm2tBJ2uy6xD7sG1d6H/2Sqpa/l+QZp1dULH0zyBxQmZoTw9jQ/iqEVshzXYD0rNsedvLgnm
	X/EK3hEZDPpjY+nQyaqpiAO534ZJcqq6wvsYMB0INz/ZyKE0fYxzwOZa3t9yNApAqSzHkKcgWQU
	lCwoE/UMR0CKDWcBmArO4h1rrFuWGSg52VaBTUUbSmks/PLIDXU55B5v4t9hpWAU/20O5Wujtjb
	b3x7lSRgj5CG0gLRP8ugPTesKquvAiQ/IdWEA8NYB9WfBI4+YM+EZAxeIcC4Da4/0aBlEW/f76e
	VS/13sIf9M5jx78NmSG7Of+6gER0gr5ZII7IcsJl0BrkjfrwaMzin51gqMNFW4sf1nEtxpOZXQi
	sPlg3yz3BWOJHIWsU6H43NlHoEv4wxnlr4lg5AgC1dIXFWGJTStnxCHWRTL9uMj1Fx/PD/3lKmv
	TEfkMm0FkK5KMPGtOITZ0tAiRU0OEwa6gYui6S8I8Z1n5oy0RQicHqCLJl/hMSTDI7I7JotU8AN
	jTC8FKkVjOVV7eo1qKdBsRC+UYxvY7Iw7jTnC20rKLYwzmuuh/H444I+8VN8TXTzYTQ=
X-Received: by 2002:a05:7022:2398:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b5d72397afmr21685835c88.40.1796753938468;
        Tue, 08 Dec 2026 10:18:58 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm171853c88.1.2026.12.08.10.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:58 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 1/2] ipmr: Take mrt_lock when filling the output list of a new MFC entry
Date: Tue,  8 Dec 2026 10:18:48 -0800
Message-Id: <20261208181849.4155628-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208181849.4155628-1-praneethb2002@gmail.com>
References: <20261208181849.4155628-1-praneethb2002@gmail.com>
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

ipmr_update_thresholds() reads mrt->maxvif and mrt->vif_table[] to fill
the output interface list of an MFC entry. Its comment says that it is
called under mrt_lock, which vif_add() and vif_delete() hold while they
change these fields. ipmr_mfc_add() takes mrt_lock when it updates an
existing entry, but not when it fills a new one.

Since commit bddafc06ca5e ("ipmr: Don't hold RTNL for
ipmr_rtm_route()."), RTM_NEWROUTE for RTNL_FAMILY_IPMR holds only
net->ipv4.mfc_mutex, so the VIF table can change while a new entry is
filled. No harm is known to follow: an MFC entry can point to a deleted
or reused VIF index even with the lock held, because vif_delete() does
not update existing entries.

Take mrt_lock for a new entry too, so that both paths follow the
comment and match each other. The existing-entry path already takes it
in the same context.

This was found by a static analysis tool: Clang context analysis
checking the locking rule in the comment of ipmr_update_thresholds()
(an LLM was used to turn the comment into a rule).

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    Changes in v2:
    - Retargeted to net-next, as Ido Schimmel suggested: this is not a fix.
      No Fixes tag or Cc: stable, and the changelog no longer claims a bug.
    - Added Ido's Reviewed-by.
    
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23) on
    next-20261204, and applies to net-next. Not runtime-tested.

 net/ipv4/ipmr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index edb6038ce956..969d5fd9f053 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1305,7 +1305,9 @@ static int ipmr_mfc_add(struct net *net, struct mr_table *mrt,
 	c->mfc_origin = mfc->mfcc_origin.s_addr;
 	c->mfc_mcastgrp = mfc->mfcc_mcastgrp.s_addr;
 	c->_c.mfc_parent = mfc->mfcc_parent;
+	spin_lock(&mrt_lock);
 	ipmr_update_thresholds(mrt, &c->_c, mfc->mfcc_ttls);
+	spin_unlock(&mrt_lock);
 	if (!mrtsock)
 		c->_c.mfc_flags |= MFC_STATIC;
 
-- 
2.25.1

