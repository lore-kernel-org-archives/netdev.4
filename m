Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528829;
	b=bURKom0HEPTxsYWTYK6t+BH0h3WwROikjqs1emIywaHO6BZFA/6wq7xkDviHFNzmIl1+
	 8QPKOe/kKYnd3KouMW3dJ8+WFf8x+8sbVn6Z8yPfBV5IUt1kIeBWGdkyrK92qzlI9apjx
	 fpSLdzarpDuC4sCHx+xLYd21GRZzI6kkRCYR8AmzPD9+qNqwcZmTm7Il9mwRbWkC9Ke6z
	 Lk7drlHu+sKoHT1pbTUCCqr+vhSgYggBkq3010ALYjU335BgZR8HXkqXPqCMv7Ajnfow3
	 PL7S4NVCQzwp6d9VLG2c8s+XP0y9FNJJyA7EgRMqiv2K/+KYIbD0KXV9chN/3g8eLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
	b=GFRx2yuV7J97AJuQmsUTnF62YZqm+pqP7wo1AmIz3mRBSdSSJOMX7LNKZyf6s/7RykM9
	 9IhV0ciOHGtaLzUJxhtTMQLIanVnVjbVYRkaLbyjAwI5vmjLQ4EjxPOUr08rHWpkm6fjU
	 zlNG4bSuNeCu7l0FlzQIpv3qG24iLQLqkzthOEeQHBXn2cDK0xvpFCG8mXC/c77bcPwXB
	 rOgZplS7SUCMshv1EbrjBsLiN9Q+aM9FRFTMLONCGPkfgL6/kF38UGsQ2MiWxOvt+ikh+
	 gD0L31w6StxFa2UUSKipNSWXlDSlQsR2c4GBAyAWfSHy42DRXUT+BilFg8+gBg30nng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+d3Brp0;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCADA606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCADA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+d3Brp0
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b271e573adso2704706b3a.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 23:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528828; x=1799133628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=i+d3Brp0wlGYJgA7FqkKUbv8YQWPfuVaDMXQ21vedsBc3RyWufGCIo843M6TppIntb
         5ElJ4+kr9OXJhYEypRuYnAbxi4d70F/K4vJXJCjzQQWfDAWp3L9Dn+EuaIRXTffjzbXe
         H5IxOErBbFWv8w9lYcI4L6Stb2XLOd7s5DDIH/ZyVjOxkBABFbkDth1I/8HeXBwsChBr
         CxvX/aFq7FMuXuKoY2ip9XtoTqp+3JTSA3NJQaAPjlS6rk9Z/D0WwhWOqNh18stmqoGg
         0JraNywWyAYDGy82mzLxymPCf4VgqxxmegJGhnHK9MkGqfnYFd2keF1DadP4gz5LJOKK
         CCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528828; x=1799133628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iu69/SX6HMRnWPoXtR5wgJR9JPMHB/89ZZA4xXztb94=;
        b=Xp744hEIQGRTaqaluoXmJb9FOl4/T5ETfFDuMsExXIlEzSDeQh26MlIFXh3ue9a1Qs
         qiJ7Y9R5A1JhTd0qBGaTvzZX+PNNhBeM8oz6vovaLH+X5mSc+OAkPt2bRN+yBSL43xyu
         J8HxVZkEZUktRUUWi8vvvTW+keqb3w5y4zbKxngkuYkPnQJ1ckVCOHUDpDygNY5aOeqM
         eAeOsElb5WEnx/PhiTS6Pf/JNZAvPV8TOiHehwwt+6VxFR6bKU+7Ni8FBE2UWtqF7/yv
         tw0nUEbhTEVmmrEEoaBxIuQQjeMhjNTpy1BKSd/5lyyh0+FJ9bRaODzMCCXE/zhy5OFN
         RWVg==
X-Forwarded-Encrypted: i=1; AL+hErF1EGhjqqIbPoKroSzkDvVtc7sgNp1j3RO0WrcwUQ1fAalvHtUc6AYUMNXULqm6vM2nlatnuak=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0iD8fagJU0LJ2jn4cuJ9jY7qERHD7P5Z2N8k5yvmEeiwDboll
	Ql/u4nv3G4riKsvBaOV+KR73ZGhb5vDa/qvWNdByZBFGIUX7SR9n+yq8
X-Gm-Gg: AZFdTZej4+vM3x9WV92QDoZeeDyitMrndcmSPvFTazNITLPixFWOYev7fn4XqmZ1Elj
	KxtkIEuhtbinjD6JKZEdP8lB2F79lTwKCkcudhErO96+MHo578CpPqenxgc+s1KahtUmyEQPFpx
	uMQcVPzH4eR8C+j9YfxxcfsLI7QwS97p3MGhFOUI1RhAdNqZLEdmKHqBNzvHNdkpHVMbZhvoKTM
	6ufi/UIjwj9nbIqngLqn7SZwdEikFuFSbVDcd3nEo6ZzHDYUdWYO0+k0ivQwCbMnS0+byIDGuUi
	CuwaYLvedbPX1l8oD3p6qneo+XXU71zgHTLcGi2R8Jb3vZgbNZ0VslQG8fu1M254Xt5zrln5HDt
	CX7rQjnd6KF3PNIB76Ky8mBCNhliQRgyDZ6ueG0KXIsaBj9Y3yM1R2nCwJp0XAJk3WMNfw+okOy
	Li8MSimVm6GbVxG5ZZuVP8NNQX8YUtCJEqkKPPEvTx7IjR4ddAtQXhCe2binrIr9tgwKYOyYagt
	BPGUM8pd9oNK5kbuXpXtZBPTiAkrUo0UbOU2mRneO2iHdD4fZ+1sOQVtphJDfo5bL1BCU5Ksq2h
	NKKpLGrVIgm4df92f+d4ct/EPzAqMC0JYxjTACFA+9kRcOyuRloXVHK1qu3vcxF5Gw==
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr17189291a91.34.1798528828039;
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:27 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 2/5] xfrm: iptfs: don't keep the device of a partly received packet
Date: Tue, 29 Dec 2026 16:20:10 +0900
Message-ID: <20261229072014.142-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

If an inner packet does not end in the IPTFS packet that it begins in, it
waits in xtfs->ra_newskb for the rest. Its skb->dev is the device that the
first piece was received on, and nothing holds it. If the device is deleted
before the rest arrives on another one, xfrm_input() receives the finished
packet on the freed net_device:

  BUG: KASAN: use-after-free in xfrm_input+0x4b40/0x6950
  Read of size 8 at addr ff110000078d4108 by task iptfs-reasm-dev/73
   xfrm_input+0x4b40/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20
   xfrm_input+0x251c/0x6950
   xfrm4_esp_rcv+0x73/0xd0

gro_cells_receive() then reads dev->flags from the freed memory and either
counts a drop through dev->core_stats, or queues the packet, which goes on
to __netif_receive_skb_core() with this device. An unprivileged user can do
this in a user and network namespace. The time to wait for the rest is
configurable, so there is no race to win.

Clear skb->dev while the packet waits, and use the device that the last
piece was received on.

Piyus Kedia mentioned this place in a patch for the same problem in the
reorder window [1], which leaves it alone. That patch is still needed.

The fix and changelog were written, and the bug was reproduced, with the
help of an AI assistant (Claude). It was tested in QEMU on x86-64, on
mainline and 6.18.71.

Link: https://ratatoskr.run/netdev/2026/12/18182382 [1]
Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: Piyus Kedia <piyus@iiitd.ac.in>
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 58bcab8104a..0c228faaf67 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -843,6 +843,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMINERROR);
 			goto abandon;
 		}
+		newskb->dev = NULL;
 		xtfs->ra_newskb = newskb;
 
 		/* Copy the runt data into the buffer, but leave data
@@ -937,6 +938,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
 	} else {
 		/* We are done with packet reassembly! */
 		iptfs_reassem_done(xtfs);
+		newskb->dev = skb->dev;
 		iptfs_complete_inner_skb(xtfs->x, newskb);
 		list_add_tail(&newskb->list, list);
 	}
@@ -1164,7 +1166,10 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 		data += capturelen;
 
 		if (skb->len < iplen) {
-			/* Start reassembly */
+			/* Start reassembly. The device may go away before the
+			 * rest arrives, use the one that the rest arrives on.
+			 */
+			skb->dev = NULL;
 			spin_lock(&xtfs->drop_lock);
 
 			xtfs->ra_newskb = skb;
-- 
2.43.0

