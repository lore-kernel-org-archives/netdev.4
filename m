Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039590;
	b=O8TNi+UvDu2ac5zjSlJbuI48T1+fHs2wnUa4lnYS/hgClPvM0JWjCAVb0AU/pBoCFJj1
	 bdbDXZaYp47zHQ8eaDJnrxWFMNPMFfnTmrImeeSpW+mOGSr+68ii/jdX5n2FWHK4PMqbI
	 6BnhHCEBnj5LNwLuiVkbic18eBI/TOCuJHZC6OEegrt5huTRYDKoEaDvZbgZUExeFbvai
	 1wYmTRlG57AOkY9IwPJxK3w3ovOlsh2GYSHbXoxxj8XDpm4zsAr9996jRx5pj2inKvM1e
	 ew1VPNTmi+uxY0XydUpZ1aWfqTNnrHprsMSAFEsGxQzg5z1n3sbx7PqC6QMD5cmq90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
	b=oq7ndphqM91KElgx4MFUxpzfjfjVEt+bW+swhKuvQS9Z+cI2qeWaKPjoHJ6HHdYgI1Z5
	 mQdCiQ02Ah3ziyrlLOZQZnWFStjDwsbtPeqNebky07zdyqUvPfiFMqXmrcxb+M2029amb
	 ja6lUwuAZI166zWGHsaazk6LqH4Q9OBBQ2ifD8/iAp4bfgmJ7yn/BtRj8D2v6cw9kSk+q
	 b0QaX3y50EDhcmNe1G/h2z7FPcUhMjOd7NDbK1dra8jv2PpbecALUffakmnVEYsAJKPuL
	 R7YpRPwLWpSlHvKQu2HrgMkK9yAcA8KkjqEmQWop7AAEwmz0Rqfypap4B+zPVDA+FRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BAA606A68F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 15:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BAA606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1195415a91.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798039589; x=1798644389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=EbrWRgRFSUIXZUi0g1QSs3dAyA2+gdwTe+xg7Ob6KJ1JrLwwvI+yaH33FaEiRytGjx
         J83Z+PkqFpiiJho+n9og05rbnXziGRvrskNagT6C5WuSpxolX8lG6fZf/r+dNP5+Xol/
         85fQszFF7JO3h7YiLqD4uX+V2upj9SVuDhVuB+wDz0I94XwgDrnXYKyq1hs1yYP3aXqB
         eMQeStzK1IJKcfSqz7gL1oVktVg0/gVhVZ+lQZMEV/+FCXDVWypwK6gefhhLAd/UgZl9
         jS7Qvko/BZJOWDR0fSUC5XExhzhRBZwaEAzky8jHrFHsorWwlYByrJi+U0CLPHt7myow
         g/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039589; x=1798644389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=wyroLKGRujWB0CKTwfgdQAdMVpu9s+hDv/tMEVemov9f5RTEDhzDczb/B2CvZWOlpa
         TDwt+3dCcqLEW3FQFf7H51SqCT5U1QzRm4IW9GqeNC95W9zBXO8QARQdmWWR9qQDksZo
         qmYyH/LGg7LRhMdeBEQLlUFfW/MqA5HXf5Pt4yA7RoVnnBpOoi0bKfWfydos09C9F1iy
         yNCHa+WfgmmGW89nAy0kxy2y4WPqSEBqxPTzPIZmkWlUO/bH1ynTA313gnUHYg20XINs
         JygdizolqtQtxnywMImTvVwwbkfRR2KJE780hwlEVgqLT/w34EX+8u7dgHa8MXs3qF5e
         ChBA==
X-Forwarded-Encrypted: i=1; AL+hErEyCIMTXTLYMmUoKQpp3G+tJdHdV5u2UWEF5AcYCM4O6qZF5unT3XSkiOiZClZ7rjHIm+8/rAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw/YRexTXIzZkfddy9YfRmzPYiqWX0fULuA1ySD2/v49P3qnlz
	+hijOohuQUnkfQHSJULCGzT7tkyMo1+Bctp2s7r58dG9WJovybo73DCLFC1yVJil1bv4
X-Gm-Gg: AZFdTZdwtTAsCDXBYyiKIBXOGhNISdl4iYQUyx/NG5awIXMCOkmC7oP86OHCJh2DgqZ
	HVZpwjpt1fYe7fewInloJ8DzpBKsjSqDhVR1S9WR7xwSIT4E7CXyFRga+jvbCRKT3BDTE6AxH7/
	E6aYklJY93ciCnQ/oOy0dxCSrE5yEnwsUnLypzoMxC9RyBpeIqPpMCcAqDFDAbMXMCCqHynbNkV
	YVPcmfuIuoXFNf9MHfPlEF4GmFxjXtIW9cDiGJZSw89tnv2YLgt7kvnsyABsj4GnW5kXqYhz9Fx
	Iwjf92N6arpnMqEuuPBrXYkdSqtPY9vRrMC0auR8GVL0sJOvq64+tyIgk26rCEAZwsDEz8bq1nW
	QJT9ebOv8uzfF1Q+LatG1oLzD31abyJnMUamx7boVussO5PJecrXREwYnk8AdA2ztTNwMhkDIVR
	bCSLEsZQWtPn6zid2h0KKpYwcfRx81Oz4u3k0YBEXL5u7Ieo/kfOp4Xx6cmDuJ+GFvqw/p1jy3G
	s65ZTyLN03DOk98UqK+wOQAA2sf61LiMcCRuBM26pYkUXnGt7tNQTAsFNO1LpF4xD/Cgx7H9Woz
	+4Xnf14bOKh65oNT+nLdOtJtdkV+Ff/wDbpTIbRXvmi5dQ==
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr2728682a91.10.1798039588947;
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm23151409a91.9.2026.12.23.07.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Wed, 23 Dec 2026 15:26:21 +0000
Message-ID: <20261223152621.3044821-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179802811866.179043.3761136736127896438@kernel.org>
References: <20261220091249.1574794-1-piyus@presceralabs.ai> <179802811866.179043.3761136736127896438@kernel.org>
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

On Wed, Dec 23, 2026 at 12:15:18PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this wait_event() hang the shutdown worker if a send-CQ completion is
> never reaped?

Yes.  On rxe, with a debug knob that drops the send CQ events while the
path is disconnecting and a connection drop right after a REG_MR is
posted, v6 hangs in this wait.  v7 waits with the same one-second
timeout as the ring wait below and kicks i_send_work, which reaps the
REG_MR and LOCAL_INV completions.  With the same knob the map returns
after about a second and the connection comes back.

I kept the wait ahead of rds_ib_flush_mrs() rather than folding it into
rds_ib_conn_path_shutdown_check_wait(), so the flush and the ring wait
still see whatever the last registrations left.

The same test also hangs the kernel without this patch, in
rds_ib_flush_mrs(): the flush waits for its LOCAL_INV completion before
the re-kick loop too.  v7 leaves that alone.  If the QP cannot be moved
to the error state, the REG_MR keeps its i_fastreg_wrs slot and the ring
wait waits for it just the same, with or without this patch.

> Can the handler then write fr_inv and take the fr_inv_done waitqueue lock
> inside an ibmr that has been freed?

Yes.  With a delay forced in rds_ib_mr_cqe_handler() after the state
change, KASAN reports a slab-use-after-free write there.  The code is
older than this patch and needs its own fix, which we plan to send
separately.

> Should rds_ib_post_reg_frmr() check for FRMR_IS_STALE after the wait and
> fail the mapping?

I think so.  Our stall test shows the map succeeding with the MR stale,
with and without this patch.  Failing it changes what the map returns,
so I would rather do that separately too.

> Can rdma_read_gids() then read a freed cm_id, or rds_ibdev->max_sge
> dereference NULL?

It looks that way.  This was raised on v2 as well, and Allison noted
then that the info visitors are outside this fix; v7 does not touch
them.

v7: https://lore.kernel.org/all/20261223152349.2630576-1-piyus@presceralabs.ai/

pw-bot: cr
