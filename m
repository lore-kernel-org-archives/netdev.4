Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980759;
	b=QTMFAO9lqI5sBlu4lrZ0wi02PA32VJeGWUDwifd1RAICkyjggxhUJqB/k47x1bdvaKr/
	 Ou0i9jo9E8NXGQxkNoYnk78ryvbHNtZpiGTanqH/CmIJxzH1T0z1eTiMOB1mDJ0GIar+W
	 55QdkkkqB03zm2sU5+uDasvj5cAO47DaoLXscwoV0JcInP5tfjTmJ+REl3nltW0PpO8ZB
	 iDeeIRM9fNXw1JdqecaX0jW7NkrQWx19W+XKVWi+KyJXLAR6xFLTzayiLlO6KQOPNNJZm
	 NZ5Rw/kO7TeX+oJ2t9TJUFnbLNl/Z2Gh52GBvILks6ZqYCRC8qhB4//zL5CNDwV2Gfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
	b=y3WqMgqEznmVzlvew2f7O9ir66ajCtngHz/BGAQT/3pEiLEEChMTfDVk0xh/mU7oJD58
	 KVtpORHOpHMXZdcTAPbp4lynK1EAEUkNpPONud2K+LA13UK6Cb3f+QU74/Q3M7aq9iMFE
	 9sh+UFESW2Hx9vgQZ6E6qfqp4TaeYXUKC7lNAMM6gwhmKYKGBPwU9U+GcPaArt9rqeGQj
	 IlWDsWzegh1CkjMexZn6P97UeWHH0OrKDcYvK85pRE9jh4hXVbkFZqh6y7FUWLUO3JNuN
	 d24XYluutekNJA35EjLc07ViK3G14lqy4Hop5rnK1zZ8QNCfiYxTC/XLWja39CUlyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5700C606A68C
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5700C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H2cAyRLt
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5587af3de8so75836566b.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 01:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980758; x=1797585558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=H2cAyRLtaQtvMSkCSrjvnusCTLDaOt/BA5MlIYESTubLh1P4xMLm1uoCoKi3XoEl/L
         2sXUXD0h+0vqZpgUQI7Rm0EnSBuVd4s7V7zk6crZd51fLGYawZ3Pl849BhUN0mmFhZZt
         ThIsdHwZgtyDkI59Zs7xuiF/o+CUwA5bRVP0z7kmdxcv1Yzb1lxAFhZxNl9ADyiS35VF
         iOjisMwl8FAD7tUvT0wwtHNGmoL/J6P3yXIjW5lUNKy/M45+d2PUH2ao+UEHKd1eGftL
         5brPPGeoOzsYfBfDNwx5x7l+tLM5JdYD6gyNFtPhXzA3EL5KX/QiZ8QKdO8ieexxR8D9
         Gp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980758; x=1797585558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7AguWI0QipMIA3+UDeBxK2DFc3aKTaoAF264HhVA2s=;
        b=oxDElF05Nby1F9gcJ6FedOvG9+zk7cyo7LY9dgSByNGb8I4BLJqe/fe9femrz8GzGV
         BJJomOck1NsPeNF6dEC7jh5Owla/hIAfTOpkh7RctzUIL6iwkTLzc9b5BZ4wxuiTgEGZ
         46MTZYnyzCW0bmrBxGAQvczhWWPgxeJsM+8WMtI/SjrHK/ts/jRq6nDNeRLiGLh9S2XC
         O//5ztCKO/mQZ8C6g4rNPLiadLY8sF6vH5cV4S5k9XfiyMPTvr2NBvWTsVmHeuh+u/rr
         tSiSbzTOM26I0qxcT5io0k2e2qooVl8VdmDmIo4T4z3//A0vx0iqMBY3AYvKzgx5e5Tg
         P5UQ==
X-Forwarded-Encrypted: i=1; AL+hErGToe7APFztADiMnF3L67GDXNI/iENqoGtRqDoBYUdbiUG2y557wd12jlMCE/MIeUzCZ5ruOw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZsfaJ6Sh4GwqoRAE4nFW2+2GdaL9HPmHYVX2XiFW2G7sylIo
	5eYl9g8QNqvo222H8M413jvc61Bc3bhCDGYn0lqDhVf7xoPxjvzkVKz0
X-Gm-Gg: AZFdTZfQToho1V1H7g/JVHTSH51+WQgMGiQtAkrC0vNh5vS5yq0QrXi/3NFWF0shaXM
	yqL3fNaJOGWj2wbmLYkbE4/fDBb1mxWweMKTBWOd7BCsRBfhsBzcO2Rzaiw7DabYGpG1lGpWSDI
	ZN2rda7tk6GFz8V1H7txnKefDjMOIIi//iN5PlrKvVI5cPyiFFZM6TpCAFf5lTSsBZdyO/DzvdS
	/1sB2Ao0B8vXLQ+BkX7ThriHHdehlnwc8/qN6HjR2tKV5cViOO/DoPSCqoS2k/MBTvFSZGpZoGr
	WPhZtoEivLc29zozVU5kGC1/N32RnVj/Z/Lfv74UYBY4/FBz7XoVhKG1a9rPxzZL0y0+lRiofwA
	7+4nEQJw8JQieE3Hz6/DS4ZIxIRXQx7ybYbXSKXFA8lGeNgN7GXNotFE1fGb9JRKwkYl1KGWMLb
	4jOgrURcW2yHYyv5iEyI/qyi+L8uML3GbUqbwdo4M3x1Mz9s48hFOJkO6ENBdOQVW7UrA6syXDU
	7T3NlgvbhchXPcxXPi+OS+EWJk5KXhsFeiVOD+ZAZfcLGZsiVKycF3QJ1lR+tKAH6yxHuHtceej
	PvFDBFQgStcmppMKvonCg0wg5wiDtTXwQt7ICABHfJUl+USqrDLxe16IFOYoHZ88aIYFxg==
X-Received: by 2002:a17:907:1caa:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55d11792e9mr130401366b.33.1796980757543;
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
Received: from Air-pasichndev ([188.163.8.107])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc812dsm60074866b.77.2026.12.11.01.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 01:19:17 -0800 (PST)
From: Andrii Pasichnyk <apasichnik9@gmail.com>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>
Cc: wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 2/3] wireguard: peer: wait for transmit_packet_work on removal
Date: Fri, 11 Dec 2026 11:19:13 +0200
Message-ID: <20261211091914.20358-3-apasichnik9@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211091914.20358-1-apasichnik9@gmail.com>
References: <20261211091914.20358-1-apasichnik9@gmail.com>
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

peer_remove_after_dead() flushes packet_crypt_wq twice, the second time
to wait for the peer's transmit_packet_work. That does not always cover
it. All peers share one encrypt ring, so an encrypt worker that was
queued for another peer after the first flush began can take a packet of
the peer being removed. The second flush waits for that worker, but the
transmit_packet_work it queues is queued after the second flush began,
and nothing waits for that.

wg_packet_tx_worker() can then still be running when
peer_remove_after_dead() drops its reference. The worker's
wg_peer_put() for the last entry on tx_queue is then the final one, and
the loop goes on to peek peer->tx_queue. If a grace period ends in
between, for instance across the cond_resched() in the loop,
rcu_release() has zeroed and freed the peer by then.

Flush transmit_packet_work after the second workqueue flush. By then no
encrypt worker holds a packet of this peer, so the work cannot be queued
again, and tx_queue is empty when the flush returns.

Pointed out by the Sashiko review of v3 of the previous patch. I have
not reproduced it; the change follows from reading the code.

Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Link: https://lore.kernel.org/netdev/179586151692.3135.13303430947283381708@kernel.org/
Signed-off-by: Andrii Pasichnyk <apasichnik9@gmail.com>
---
 drivers/net/wireguard/peer.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireguard/peer.c b/drivers/net/wireguard/peer.c
index a1eb33b07..42bcc33df 100644
--- a/drivers/net/wireguard/peer.c
+++ b/drivers/net/wireguard/peer.c
@@ -130,6 +130,14 @@ static void peer_remove_after_dead(struct wg_peer *peer)
 	flush_workqueue(peer->device->packet_crypt_wq);
 	/* b.1) For send (but not receive, since that's napi). */
 	flush_workqueue(peer->device->packet_crypt_wq);
+	/* The encrypt workers share one ring, so a worker queued for another
+	 * peer after the first flush began can take a packet of this peer and
+	 * queue transmit_packet_work after the second flush began, which then
+	 * does not wait for it. wg_packet_tx_worker() reads peer->tx_queue
+	 * after its last wg_peer_put(), so it must be done before we drop our
+	 * reference below.
+	 */
+	flush_work(&peer->transmit_packet_work);
 	/* b.2.1) For receive (but not send, since that's wq). */
 	napi_disable(&peer->napi);
 	/* b.2.1) It's now safe to remove the napi struct, which must be done
-- 
2.43.0

