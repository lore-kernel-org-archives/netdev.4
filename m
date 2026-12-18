Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622519;
	b=5smrG59kmzwpQruW/rUpsqrlO6eiq3DYMXwJ8L33YCYFUqCCEC2qR6B8G+M8KNKlmLkk
	 NKUDfCL3jIvNWftWLF3WX9ggGlBZucszPGIC/8v/U3KqBAZN2Dj2wGbm3yATz56DgVF8P
	 eiTrUuHkpcwObWyYtJEgjunbKqcgurJo7FvZuzhVUztHkuw7LwZXMTp7bvtEPUMU3LtfL
	 DYdRaZRmU4sBXY495H1I8ogtXhA83qDcWwnRhn23cRe07uEQnCVSByfikSnEX2NOp21uq
	 MAydx+y4Rn7wEmpLNYRkzpT1gzyQ2TyXNkHEpJWnqIYUo7AAYg0aHRsiTumkD+mdprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
	b=hsnpdJxSbQhpa3XstnQdUbh8feRURqhXOJEpTJjJA8ovDSasNrj05MTuMYUqJYdoDT9b
	 WiBIXiK8rvi72wcFjMTOYJyAhuANqVHRxPFMgexRvTDA9s1tuQwv0GXTnQHCHI08V/8Ut
	 1qenwt4JAcy1L39cy4ymIiWCPkiMBo8EWT81ZfvBK4YQ37cj7ABOyyu/7TwXddINEhnn8
	 p/kpYXB56qgOFC7hl36Sh+Gz+2iyUPkAqfqGYIv7iPC33xsqxcY+59rmKDew8lJe19y94
	 y62dVk/4V3O4SQrcCGZpRScy2nuVsrewn/OtPuGhCxV96vKj9fD/6tKtprMToYYjkSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E296606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E296606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3760362eec.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622518; x=1798227318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=eF5VB7nlqNMFctRg4+Kj95EFRWuPZnS5GHl8OK9DaU0ALrcpkWtQ91CaUKGVjJw/4U
         Nx+6vg9z4BpSW2lG3B6Rop9FK1VISz+VluSNV9w7ZXqdPBd0E/7spcRcEhvahqqEmB7+
         Q+rrtabVFso7Vzl1Fq2QI9YYTlxtSt9Hm9MNbf8VfWkUdJgXARbzG+/c/tvEo5ZSkZCE
         h4OSeKMl4WhwApAloAQdHsuGGjuF+YM9M0wIy0tU5eQ6rS+6XESUdZnHyLrazeMFuTLj
         dq7SJ86YiT3cCGdgtRJwWQHGHnM7bR8OvnvX21fF93xWaVL3FxfE573L1rcbDZeGcs3e
         0Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622518; x=1798227318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=pjV5D9tX3Tl60FthQxw72a/LS3Rqxu/v/NJl90T9E5ilUsn62lgPGCOkpkDtyPhiJn
         LPIvf1sa0ErqN/FZlIkbDHuasuPfgDoCYDn+oZUh4BiMJ5VkSFoLHsU9HBOVRsrXPdOL
         45lx+ICn5sQLao9LKXrQcN4O0VHUENmx0Ke3cvW/61cF1u7cqvnvXFJdwRmjK5BQkPWa
         ABGsJbP4utgQjb3grylytvYwYS9wXw5f06NIp54sYho3JDol7/hGkyQWbegGfNsgAkS2
         0iqRoAPqv7bGq8iN34esr7SdyGffVeueHs33Tmq6NWzeuessAJnlugq7e6fmBczupM8e
         b5MQ==
X-Gm-Message-State: AB4q+uE0QyWOBdMLHBbqGb1OC9n8MJ+SdeNXfc4CXsPBq8fy+cCgwqfD
	2OUwP0vrt18z9tW2N968rl54LOKIBKCQjGIx+/K4KVKZfWv5TP6yMw2/29dEab49nw==
X-Gm-Gg: AZFdTZeWIHzUx4gKdUDvsKoO8BaT6SlzGPgyT1uIVlHwfofPMHlziHIl0WpxOE4kUiV
	cZXM4YaqLMS4lFKSZKRIB8l4fUZIarXV/ecMoe8XnbYAblhJIcMtuuDuYcrooDvtW+uXO6xTV0e
	XOmOiQbyxjDAnHzwe0rEFxL/bMkXlnE4rDMc8sPQ82ZQaXsuNaQeucxCssRdg0pAyFP8J7WSwcB
	3dSAJLyJN7nJmXdQgLoZ57b/RX1J/ltFk7gQ/Bt11BBgUgbiqmEDZ/vHqJ+ncna4tCJjs0T4+lA
	cOD664mzTJwMWdFHakkP30gf7e5MDQsN04x1odvtbBNXYvz8OQOPYUj2BiEbAsaYcljCHwQWksV
	jOVCbWDBa4+c1JrtD0HGrDAIhSAspIIY0s8Fg6aV8Lw7Mur/1kehjuSpeSZQ0Ehay/P+JraAeuK
	4yvu8pshHrNpWd9fFL4A4YG5VcYMzmJS9WK2njkSOuBHVt4KjlSMguvFlZbwQpR7J2fP2oNdquz
	dse6fVJkvXHrspl07VZLrmP638BYknHKNrt3E1TZdOGhtcBQo7zxEXtB7u4XkMZ0uAVrKZmjFEd
	/b+xfckHn5lQg4W8d5h9QrI5wbkuXRGCCImA8VZVfTlN9uo/G0FvUGL1z5XYVDrUcNgs0cY4elb
	+iGB71DtS1OY=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr8253068eec.1.1797622518010;
        Fri, 18 Dec 2026 11:35:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm28542986c88.1.2026.12.18.11.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:35:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+aeef9ea503bbb0ee@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 12:35:14 -0700
Message-ID: <20261218193514.1371508-1-xmei5@asu.edu>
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

lan78xx_rx() splits one URB into frames and rejects a frame shorter than
the FCS, but never checks that it can also hold an ethernet header.  A
device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
pull, which skb_pull_inline() refuses.  The head comes from
net_hotdata.skb_small_head_cache, so the bytes past the frame are
uninitialised slab memory inside the object - an in-bounds read KASAN
cannot see.  They reach userspace as sockaddr_ll.sll_addr and
sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
core probes VID 0x0424/PID 0x7801 with no capability check.

Reject the frame, as usbnet's own rx_process() does for the drivers that
use it; no conforming device emits one this short.

A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
including kallsyms-resolvable pointers:

  [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
  [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
        kallsyms: shmem_file_operations+0
        kallsyms: ext4_file_vm_ops+0

With the patch the same reproducer leaks nothing.

Cc: stable@vger.kernel.org
Fixes: ec4c7e12396b ("lan78xx: Introduce NAPI polling support")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2: Correct the Fixes tag; no code change 

 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..18284d487006 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -3962,7 +3962,7 @@ static int lan78xx_rx(struct lan78xx_net *dev, struct sk_buff *skb,
 			u32 frame_len;
 			struct sk_buff *skb2;
 
-			if (unlikely(size < ETH_FCS_LEN)) {
+			if (unlikely(size < ETH_HLEN + ETH_FCS_LEN)) {
 				netif_dbg(dev, rx_err, dev->net,
 					  "size err rx_cmd_a=0x%08x\n",
 					  rx_cmd_a);
-- 
2.43.0

