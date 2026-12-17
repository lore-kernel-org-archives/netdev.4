Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483265;
	b=IQy18jAhrwZflFVRwsEhZFpXulFka6Z3PXJjZvE9nix/aViuDmO+5WH/Ez5GMUlP9k9U
	 EYbSmw6u63ts75qIfrjyAXRWxGex1gymYIBkvbI1eRWU1cBcSyqFYHEhN2NUK1E8F9ge+
	 h8V8OOyGUbH0qGlwUxSwv7hbGzaAOg/fzm3/zqs1q09KXTwfH414xvnEcSG+WexTUvstM
	 AK6UjVNzvWJ37IaTb00kpWhAbfHfP39jWfNiCKy2z+nyj3cmKLfmUgKSWH0YR9T/gXLbA
	 lMW51Z18LG9unLVKYp6eNdxiS7TCLiKX00TjJ9fRDN91bI0sX9SZQfnlxEkmk1/IoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
	b=3GKlY4gGFy8M/BbMpHfLZdY927735nSzNSTvV3rnC8D4DI9vVVAGTbuF/3YT6veSilW6
	 XoVSx/Vwq/vE/1Od3xsp0uDYmdMieeUsB0uCnah/g0IcnrkopTMQ5R4Qu6pD82G7lNhCh
	 21hHxqPC4qeyC9PD7SWjtJM9rAObzoR1CUpdVyPNbngjE6/HsBR3gDGpjY+COIY1Kk6/p
	 QSCYjXfR7c2uMbBplYSSRzGrI93Ee0ETJTC61zxTdEGUEltpO06qYfs/aEoiIqHqIECgQ
	 xJhsmNKU82BHT147k8BmKf+exqp0qM7GeCSbyRIr3zKklvPw4xCtYS6E3H/nyNWvycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="bkP23/Hb";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0DB606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0DB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=bkP23/Hb
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so318008c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797483264; x=1798088064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
        b=bkP23/Hb2/0p4FCubxRnnt2FaFTY1QZaGwSCkFIr1s8ht3+XEF0m/ccnQ2WzITL2w+
         ibxLS4GCg+0qqwQsMobftrORIAfQs3etMiDvYhtpCzjoTwNOWzQraiDMIud3CVahTWJF
         nwlbvqXpC0CSqDF32GThyDJfHctRvbJRSwnJnRWrQu21oPhTnzi53dAPCpPLPmQyxNGk
         4BWTQ87fW+iUYECuBJCXfQwOiG5JPyeNrE2r9Z0nNck6mB2LtPijTJo/rt62f7pVpzxG
         Y4xW/Pn1Hqk0091RAaBJIgK3TrKJedTBP7UC/dPoIHIpH07BUf1OrWJ4fG05IjbhWD00
         xMlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483264; x=1798088064;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
        b=OxJZbfwRn0qfprv3nE6cZEc9dPzvQKWAeN+1RjlKUI2xN2WZdAS2/X8xO3J0cOhmVF
         Nvw4MdgGkLm/1/AqHjxTC3NmmztFH7fmcklOe/UEEYiz+ACOfgIQC2PBV8KR+CWQJ2ab
         nSl+/b8udKhmvup6lO36JX8C/RakSJvuXLbDsVE/tBnZvTLZ5SzPduEq/gothldnmjKL
         3prCWnIlqtxcgRT94XBv68IpicYwVJXZv2bcb/t8NMDAIelzVCWZJqGShdXsDUJklGDr
         ZuWQsSNvSZEn5uVqoBSTcOkPKayYq7TFpgBdkscmU4JWQMOkeU4U6qoQP3BSZSL4iRHx
         O1KA==
X-Gm-Message-State: AB4q+uH3h6gGIVj787ubNcuCkP/DHEgWHLbwOpnydm6jyZKwTwazy9oq
	nZZoBX3xhagQZ4VTy54cK7+dWVyr471QP9n6oAvN8C57e+a5HOCIBA/nX4IsCEYacA==
X-Gm-Gg: AZFdTZfHuO+VFRg5j9cViLrOGboLZOKCtB7TmZI7dzoq3VTeICNXsQd1k2bB+1JeFcH
	PcaeIRTlrHVk3ngcNXSJmO4vMFYQh1TDWTEb/aRDq3YouNmZn71De6Jv5N/6zQikoC/iJE2s43m
	Yb18vGl2P7O+6uEgnLnlETgNsq/Vmhb18yh0xfkbBUdVYHhbDgrYG/ChDkUA0ty/6tyGT9pf+xL
	o46uCEwSg7BO3sVXlE3ntQUhyrc2gEpp4VhqwOJ9wC9ZI0NkTIZLx8aF5Z3fsjo5oeVyRnj5Sj0
	o8wJAxFIYpc7l45LN9IGMxgJqzky1tNPq2AS9+c5l1xQBlCWyG9ynTN7ScvPOGAdkauq1Kq0nVV
	ddsQ3qWTcdGWEPLLLqmNQTGruFUR2ymLxRztzcLo9eiO6bxUCtl4NiJJkfqzuDcauNOnGLGpRea
	vnDSO2+tUwY4RIQ3PXHlUAryUX3ZJYD8XaC/1UkztDlanAPCnZNP9j8P/VixbEbv3XawobhNwwB
	JV78dMQK2OGP11C06qquwthbVM177EXp2jUY5eg1zkG2a0QDcXq5TFUOfpQ9NfsC89OCtRU7TUj
	L+naJqDLVRRcoe/ifM0EQzvabbVVTwXmyIZ+RUv271KL4E+avvNArTUukGJbiYp9aLWY2bmslfV
	UMb5XnsNl0lFZ
X-Received: by 2002:a05:701a:cb97:20b0:1b6:2b65:a582 with SMTP id a92af1059eb24-1bc0a21fa9dmr587248c88.11.1797483263452;
        Wed, 16 Dec 2026 20:54:23 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm15597701c88.1.2026.12.16.20.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:54:23 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org,
	co+8a042b878f695f2b@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] net/packet: clamp macoff to the frame size for TPACKET_V1/V2
Date: Wed, 16 Dec 2026 21:54:18 -0700
Message-ID: <20261217045418.3747867-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

tpacket_rcv() places the packet at macoff, which includes alignment
and a 16 byte gap that packet_set_ring() does not account for when it
validates tp_frame_size. So macoff can point past the end of the frame.
TPACKET_V1/V2 then set snaplen to 0 but keep macoff, and the dcache
flush loop walks h.raw + macoff beyond the ring block, handing a bogus
page to flush_dcache_page().

Clamp macoff to the frame size, as commit dc808110bb62 ("packet:
handle too big packets for PACKET_V3") already does for TPACKET_V3.

Crash triggered for this bug:
  BUG: KASAN: null-ptr-deref in flush_dcache_page (arch/arm64/mm/flush.c:79)
  Read of size 8 at addr 0000000000000008 by task init/61
  Call trace:
   ...
   flush_dcache_page (arch/arm64/mm/flush.c:79)
   tpacket_rcv (net/packet/af_packet.c:2525)
   deliver_skb (net/core/dev.c:2567)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:6401)
   process_backlog (net/core/dev.c:6921)
   net_rx_action (net/core/dev.c:8242)
   handle_softirqs (kernel/softirq.c:669)
   ...
   __local_bh_enable_ip (kernel/softirq.c:473)
   __dev_queue_xmit (net/core/dev.c:5139)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   ...
   udp_sendmsg (net/ipv4/udp.c:1481)
   inet_sendmsg (net/ipv4/af_inet.c:866)
   __sys_sendto (net/socket.c:2281)
   __arm64_sys_sendto (net/socket.c:2288)
   ...
   el0t_64_sync (arch/arm64/kernel/entry.S:606)
  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
  Internal error: Oops: 0000000096000006 [#1]  SMP
  Kernel panic - not syncing: Oops: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: co+8a042b878f695f2b@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/packet/af_packet.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 77b2a7700c13..a06dfc30a013 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2379,6 +2379,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 			snaplen = po->rx_ring.frame_size - macoff;
 			if ((int)snaplen < 0) {
 				snaplen = 0;
+				macoff = po->rx_ring.frame_size;
 				vnet_hdr_sz = 0;
 			}
 		}
-- 
2.43.0

