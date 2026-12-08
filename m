Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723557;
	b=byv23oW3yNLSZF8xnbaxQZluV2wKfmZUKqr+O7bykZtLCjtxpWxFlQS2IufJ/1mSlkTn
	 tbfgiQSa7BKzXAVXQRIZmCUtu+QNA7KY53BdgynBidnENooVzWetlrqYvaX69UKMWtcrN
	 6nW2dtvB2apc9rcu/UwVCjngcxXvbslNilGOiRZtpbM3TptHwLDHs5oA487pNC6S+0RS8
	 /AymViszhQPgKZCHoV9lkx3QzNd1AvqfTiyfg8v4ZWD9y6aQQddkPt1P8O5OsSnuTVoOM
	 /5x8MteS5BectXYx5Cu2AEiZcOwWyjzqH9LZ4EOejj7ZWW4miUGF4+EcB6O5O37t+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
	b=I93DZwDpHVcPtxtOwXiILNHPpOSYHpb6yAjewHcgECcHcUTEAWpzGqzKmw0lXy+RcmC/
	 93QgwmB41YCMTlmdnKwTNKVF7m3sFK3POOUwxZOWXim3GjhQxHaCz/E8efbes5bmHlGjP
	 1kLYK8CZXNc6TBBcknw7OyU4EpHnCH5cEtFO92KghR8a9mhREAbK3jdqXUJMnE7Cjq3w4
	 ZJKIxAByCLlfMNjbF6dUO23a7bPXLwzQbau12RVDXHiKI1Cgo5m/aBzBatyV9e5nKjmLw
	 +u8XAtNbMMplskwmRLQmEEJ1/cpfjoVXeUsFRm1MTk8gmUFGzoahq7qxONMaw694gCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYKgZzT5;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF3E606A32F
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 09:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYKgZzT5
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1512324b3a.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 01:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723556; x=1797328356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
        b=lYKgZzT52Uu+z7r3rcVx5qpPR0vto6K1zgAzmCXAyB6afUYNDSlCj4bgR0hfUKCmVV
         ukvZhIt2ikHmvfTLLuULjEEatqJY/RRZbXQVZ2JH6qNXwzhnrS1RrfNByPB1Ri2cKIiW
         7PTaRpbDX2Ot2nee33S6Qg3oLkXcHq8S5pwmq8hA3mkg5RlPlSEY0/VrlJD4Zz307VqH
         edLi/9ViLNxrWuyekxELw3TdDQuQ/TjX43LkyJc91JAtzZWm5jdtLyM6GglbEQuu7Hij
         CC/nT3LwdQbY+CuowXMq4RdGXKxUC/WHt7HABM6+4ZpeZ9DCh+8DN/4TeVjQTBNcmo6f
         sf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723556; x=1797328356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
        b=k2QkdQUDZXZ3VwaY2gPt+BqtbVAznVdCwvwjTgN1U3ewuXxKxwO+MqcmfqpCT//fSc
         mOjZYNsBvy0gu2xiJMtrcXxMl8wYcfG/MOFkYJvIOL9eVlrpcuXlaK2DfOh0B0sD4/v1
         AvW899GiKNCyhCI5VFs1rG+Ia4IFG2L4JQyn4hoNvqFHQCkwg+9fNuFuWw4+RDLzG8Z4
         kRHIjzeurt0rtQ1YjxcTFgZsy0YSpc5g7SId19hjkB8psDxhm0gOeROiEcBvm64OpOen
         YwRrZdNyE79jjUX/gqEAdirFWOiw6J+FS0vKOCC/HYczPVPtveEuRtDFIXuLDscHbJ25
         DUzA==
X-Forwarded-Encrypted: i=1; AL+hErEJ82TeDSpB/njWFUfsd7JCXeseXXzRRvPqey/qtVUDpb37wsb9OKLfGpzpBWoWwoxjnr1GvTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG0U6GdSRqC0zEL1ZJ3QIPQJ4qt2BWgFHjlxeCEACHkjmVJ09R
	A7I2+AQqkkjWeC2Sv+lqDSQ+hcHomjDNAmIaJw8ORa4oByBuW8I7HTC1
X-Gm-Gg: AZFdTZdDT7ktXNAf+b8ZgwSqLfU8PNaG/gNlWuOLtqWyLESh/pCnDzUT1rLGYb5uQQZ
	oEbzfxuNmUGZDpWR82eK349ec/Jvg4iOpQrcWRGp76HyLUZXcp2N7Bmu3du2sq7432IrP51HfaE
	rqUf0iU8ugb5NEkVxt+imDyFYVC6N1HCX/cn5L1OaEfd2Io8M7PfEigeycC/b1pbYEih408WbKH
	l/xA2ct5axM4GnlRsPjchTwqq7PaoyrAUa2gbOmqa+5u9yc6ix97R54rG/BIrxMBLYQUiKAbEtM
	GxxrU3t9DJ1SKTfluCbV2Kxyaz94VrEgaKSfYAT2t3V/8zijcrXHIi1CbaaZjE4q3WdE3ppee5U
	4ACyZ9+68n/FUhZfgpM6vnECpFUsoGyhub13utZsh+kpuahHRdAQ1W+x/I1MAw4KVisDoCGm8ci
	4ivPXe3IJngoFhNsZDlhFMa2kidrB4CoTrU9JAvNNDTJvlL40avt9u45k3q/JxZzsrh5e3vw1Dl
	a1DbZF29q5eII1WDd2g+NWCRWs+2PXe6Phu9B6saExZXxGNpq50o0ZI0gV75h4n8z0m5X7bvLil
	8nv4Nc1CPZTf4pQMjqFp+f3PLU/JGmCTtFpWQXN+JeNze/qFnKba
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr13112925a91.5.1796723555797;
        Tue, 08 Dec 2026 01:52:35 -0800 (PST)
Received: from dell (pdf868d5e.kngwnt01.ap.so-net.ne.jp. [223.134.141.94])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm3395645a91.13.2026.12.08.01.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:52:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alex Austin <alex.austin@amd.com>,
	Andy Moreton <andy.moreton@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	stable@vger.kernel.org
Subject: [PATCH net] sfc: clear efx->xdp_tx_queues after freeing in efx_remove_channels()
Date: Tue,  8 Dec 2026 17:52:27 +0800
Message-ID: <20261208095227.288494-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

efx_remove_channels() frees efx->xdp_tx_queues without clearing it to
NULL, while efx->xdp_tx_queue_count remains num_possible_cpus() and is
never cleared.

On EF100, ef100_net_stop() calls efx_remove_channels() on every
interface down. After a single up/down cycle, any subsequent
ETHTOOL_GSTATS query (ethtool -S, which does not require CAP_NET_ADMIN)
enters efx_ethtool_get_stats(), observes efx->xdp_tx_queue_count as
non-zero and efx->xdp_tx_queues as non-NULL, and dereferences the freed
efx->xdp_tx_queues[xdp]->tx_packets pointers, causing a slab
use-after-free.

In addition, although a subsequent ef100_net_open() normally
reallocates and overwrites efx->xdp_tx_queues in efx_set_channels()
(after hitting EFX_WARN_ON_PARANOID(efx->xdp_tx_queues) when enabled),
if ef100_net_open() fails before reaching efx_set_channels() (in
efx_check_disabled() or efx_probe_interrupts()), it jumps to fail ->
ef100_net_stop() -> efx_remove_channels() and frees efx->xdp_tx_queues a
second time. The same dangling pointer is also left behind when
efx_probe_channels() fails in ef100_net_open(), since it calls
efx_remove_channels() before returning directly.

Clear efx->xdp_tx_queues to NULL after kfree(efx->xdp_tx_queues) in
efx_remove_channels().

Fixes: 965b549f3c20 ("sfc_ef100: implement ndo_open/close and EVQ probing")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compile-tested drivers/net/ethernet/sfc/efx_channels.o with W=1 on
x86_64 (0 errors, 0 warnings). Verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest using a small out-of-tree test harness module (as QEMU does
not emulate EF100 hardware) invoking efx_set_channels(),
efx_remove_channels(), efx_ethtool_get_stats(), and a second
efx_remove_channels(): before this fix, KASAN reports
slab-use-after-free in efx_ethtool_get_stats() and double-free on the
second efx_remove_channels(); after this fix, 10/10 iterations complete
with 0 KASAN, BUG, or WARNING diagnostics.

Note: drivers/net/ethernet/sfc/siena/efx_channels.c has the same
kfree(efx->xdp_tx_queues) without setting NULL in
efx_siena_remove_channels(), but siena does not tear down channels in
ndo_stop (only on probe failure before netdev registration or PCI
remove/reset), so it is left untouched here.

 drivers/net/ethernet/sfc/efx_channels.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/sfc/efx_channels.c b/drivers/net/ethernet/sfc/efx_channels.c
index f4dc3f3f4..1a933c970 100644
--- a/drivers/net/ethernet/sfc/efx_channels.c
+++ b/drivers/net/ethernet/sfc/efx_channels.c
@@ -760,6 +760,7 @@ void efx_remove_channels(struct efx_nic *efx)
 		efx_remove_channel(channel);
 
 	kfree(efx->xdp_tx_queues);
+	efx->xdp_tx_queues = NULL;
 }
 
 static int efx_set_xdp_tx_queue(struct efx_nic *efx, int xdp_queue_number,
-- 
2.43.0
