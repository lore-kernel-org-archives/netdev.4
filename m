Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615256;
	b=gsiEH9P3fWlCoA8XCcdoYFkbDJmkI2bx9XEKvwOd7OplK/OaPtKbwtMd00TLfxVvqcbE
	 O8xyR5PyK3/wn25F2dOODvVZSdtNfCmUtdgeUmp+iOi4a18zzceQDkI4Lu9are8MRGlr2
	 +hMxV0lzpniYWrXRHS9KR1fZ77l2RmkwNwEzjQrY+H6zZPvGiXjJRxg5q/RsUIPcsukNv
	 4sZe/q7TA+NWNxUrqmh7PVIb+M4wFNg3SbYZ9/vxmIFEZSFnS28MY8SxbE2L5I1r+8wom
	 fXMQbLL/Osy4pUM4b8NSEDaJhFIy63xQJASYai3RX/RKFv+Lp5Jz3EDKQ3iw1ctxFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rhYvSsfWEngGqE4apX1UWD5paEQr75+vgew4GhDC3cU=;
	b=0g2UjqUvRGuU1MaG8Cp37+3VXDzKtMyZQ7u4Qb1+YJ9F10iSAh/xuT2PgcQuZSeMq/mA
	 mF+APp7+/iE7z3Gz3+KHQz8NHL9cSYzZiHHP6x/1BTE5DVk+NlyOReICLt4wtq9Nr1/AW
	 zQGIilj4UMgVoFb1bOiZQadIURFVR7b63snd56/SxqDVeCUJheBfuNKRT01iHXsM6I1Hm
	 +L3GchMQtwxqlEVhhX0eL3RCo1gbkbGpv2r6YYPFIfJ99xB3WC+YIEnk2oYT7uiiDmjCO
	 VrMbiAwIi1RD/isU6y+TtJzopnwbpkUFpwsIYDaY51gOxieunVPL6RPLaVRjU8dk4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nSSjiX/c";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E61606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 03:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSSjiX/c
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02ee04378so26059645ad.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 19:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615255; x=1797220055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhYvSsfWEngGqE4apX1UWD5paEQr75+vgew4GhDC3cU=;
        b=nSSjiX/cs7dOllZW+ngKjhGr3alfzW2V0bH73r1OxG55LvHGn2vkbBgm/x/9HKHRF5
         Pa+GhVr/1655//TyNxa5VQRqo5ajs7Zta2MFn8WXZuvfKcArmBYwhMzhcWLWebU9es5I
         PXtjp2qDWPKeUn1IwO7+lxWVzRuWFBgroMWYDS21FMaN8LYY6G1ur+4WNQkT7JDLRYv2
         JV+E0pDEqCyj7i7ktPuMLgV/x5zX6JMNkw0qB9djfcgZ9b55e4X9Z5w7vxOivOWq0eVR
         ycykk5w31TssZuLE/D2Wv7lxtKLLKXqGge43tHl2rO46hmj3P5z2aBezslVlXBNosXHL
         lvJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615255; x=1797220055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhYvSsfWEngGqE4apX1UWD5paEQr75+vgew4GhDC3cU=;
        b=GiCpEyGkePa1Pv9/r9+fI3WwsYo81uRwqLVxz/PiRDjTNgtxwwTFkS4HNSm1LikO8X
         UqN+19WoCS8DapPoN512LjgaO/YZOiWrbBlsnEiKzwiGIeGKiqfuDd9EoZw9tW1Ji/ya
         aV7RFGbEljJKvLYHAAdbPIiBIDazr4YOpQfjCG5Yb3Fsbj/yMN4CmgpYB7IhQO3p0dkH
         iWFAB5tB09bn1T2dNG748ifWrbJCtlOXZwgT6Oi+zmKdMBhxZUM3US2GsGhzWkv6IbRS
         1D4DJqSutZsllQ1ZWo4wusaMeckIm41E4OMbVqriMoq34YDF7ruvqO+9tC+OPk/Pk0m/
         91eg==
X-Forwarded-Encrypted: i=1; AL+hErFeSy82gQveZcTtsrem3clT/j0wkyP/Yw/mooAplCtS1U9mkiydGGlTMzkrhu4/g8I/zJ4d63I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWy5hTcc8fKcYLLdqapAWcf7Mh5AXonAUAveG/JDkTG/SUkWoV
	/7MQq5ExfsTmqJAMjn160WqY29mglLXLKXgpKE3dcFTEplKTpTkl1xX5
X-Gm-Gg: AZFdTZeuMUBPN1+rHIsaXNcHJSQ4UToRg822L8ylWFH3QvIUgglsC96Nb26RWnFuktl
	+Yc50JvyaU75lE7op4XywplyPJAEl+9tVbkMuHtFCUPN0xUaOAMeLqwZwfSSLWsXwHUrj0Ww6Qv
	K13uAU8XWAUm61OYtIuCo9lKhXOfWZE5+M3Z0nru2Hlidg5gdhWXVXqfhngGGW3Ee3FFGgBi5zZ
	oxn6C3ychZ4QTKstU8/DmKNM5kwemX0e9WfUab3PYqyTTMDHF8BQHDpCyMfQ1PXueyGKwUpeTg8
	QpABysCEecemQSvp3capRVAH3Tr6hFeflum5hMpotQrxY9mbXkys0HUmGaSohbOKXMGtzG/MOCC
	WlrmdJhqb6sGrGCrfbf42v3Gc68eXzn4b7yU4A614Xt6beAkNsVBK7T42fexwqez/ZXldmbqiTI
	SDc9yN6f9R0NKDQxPoccMeRuw52RCJxxUfjjcd1GHJp3E9mL65FlogQfhtvgWCpB00DS5h3zIeZ
	f14RdZi3q4g0/YxSpIehJg9eJukVoL0DDVBWU5nTt/0U99vRuRY5Km4lBzzyBAbZMSSNKj3lYcC
	Ue5jEt0pLVZH0/iwResuQDS7tGT3l6VlhpHquEckggdLP93WTgkpB1OHFLxnzUtRzN1c4OJTkuV
	HMsHSsNlzZCv6c1P3PxAWygEu4blTJ9JYFfhiXByXbh5FAyPU9oABRaSk5sqwdiz52b5yZg0Rj3
	dialmmNZnLD/BpFghLDF8=
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr8104252a91.0.1796615254658;
        Sun, 06 Dec 2026 19:47:34 -0800 (PST)
Received: from ryzen ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm20215876a91.9.2026.12.06.19.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:47:34 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Felix Fietkau <nbd@openwrt.org>,
	Simon Horman <horms@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v7] net: bgmac: fix RX frame length check
Date: Sun,  6 Dec 2026 19:47:12 -0800
Message-ID: <20261207034712.944868-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

While reviewing commit 77dac783f113
("net: bgmac: rate limit RX error messages"), Florian spotted that the RX
length sanity check compares the length reported in the RX header against
BGMAC_RX_ALLOC_SIZE. That is the size of the whole fragment, including the
space reserved for struct skb_shared_info. The data area handed to the
hardware is only BGMAC_RX_BUF_SIZE bytes, and the frame starts
BGMAC_RX_FRAME_OFFSET bytes into it, so at most BGMAC_RX_MAX_FRAME_SIZE
(1536) bytes of a frame fit in one RX buffer.

A corrupted length well beyond that limit passes the check, and the
following skb_put() runs past the skb tailroom and calls skb_over_panic()
instead of dropping the frame. Lengths only slightly above the limit fit
in the alignment padding at the end of the buffer and were delivered,
with the data past the buffer end being stale memory.

The check has no lower bound either. A length below ETH_FCS_LEN wraps
when the FCS is subtracted, so skb_put() asks for almost 64 KiB and hits
the same skb_over_panic(). A length that leaves less than an Ethernet
header makes eth_type_trans() parse bytes the hardware never wrote.

The other limits in the driver do not agree with the buffer size either.
The MAC is programmed to accept up to 32 + ETHER_MAX_LEN = 1550 bytes in
bgmac_chip_init(), and up to 32 + mtu = 1564 bytes after
bgmac_change_mtu(). max_mtu is BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN,
which leaves out the Ethernet header and any VLAN tag.

Such frames do not fit in one RX buffer. The DMA engine is the same dma64
engine used by b43 and brcmsmac, and with BGMAC_DMA_RX_OVERFLOW_CONT set it
continues the frame into the next descriptor's buffer. bgmac_dma_rx_read()
consumes only the first descriptor and parses the continuation buffer as
a new frame, taking its RX header from frame data the sender controls. A
bounds check on the length cannot catch that, and the stale memory in the
rest of that buffer is passed up the stack. Any sender on the same L2
segment can crash the host this way: in a frame of 1537 to 1550 bytes,
bytes 1536 and 1537 become the length of the continuation, and a length
of 0 passes the old check and leads to the skb_over_panic() above.

Overload alone is enough on a BCM4716 (Asus RT-N16). Once the RX ring has
run full, the engine completes a slot with a length of 0 and leaves the
rest of the header unwritten. A 950 Mbit/s UDP stream to the router
produces several hundred of these per second, and the current driver
panics on one within seconds:

  skbuff: skb_over_panic: text:80446d10 len:65598 put:65598 ...

Fix all of this:

- Program UMAC_MAX_FRAME_LEN to BGMAC_RX_MAX_FRAME_SIZE, so every frame
  the MAC accepts by its programmed limit fits in one RX buffer, and
  limit max_mtu so that a VLAN tagged frame at that MTU fits as well.
  max_mtu drops from 1532 to 1514. The limit does not follow the MTU,
  as receiving frames up to the buffer size regardless of the MTU is
  what the driver did before. bgmac_change_mtu() only wrote the MAC
  limit and never updated net_dev->mtu, so the MTU seen by the stack
  never changed. Remove it and let the core set the MTU.

- Check the RX header flags. The MAC is not set up to discard errored
  frames (CMD_RX_ERR_DISC is cleared), so frames above the programmed
  maximum still reach the host. The layout of the flags is taken from
  bcmgmacrxh.h in the Broadcom SDK: bits 11:8 hold the descriptor count
  minus one, bit 7 flags an RX FIFO overflow, bit 4 a frame longer than
  the maximum frame length and bit 3 a CRC error. Drop frames that have
  any of the error flags set and count them in the matching statistics.

- Drop frames that span more than one descriptor and recycle their
  continuation buffers without parsing them. For a frame the MAC flagged
  as oversized, also derive the number of continuation buffers from the
  length, as b43 and brcmsmac do, and use the larger of the two, as the
  4 bit count wraps. Other lengths are not used for this: under load the
  BCM4716 reports a handful of frames with a bogus length (0x43f8,
  0xf38e, ...) and no error flags, and the slots after them hold normal
  frames. The count is taken before a replacement buffer is allocated,
  so it is also known when that allocation fails, and it is kept in the
  ring so that it carries over into the next poll.

- Drop a slot with a length of 0 on its own and count it in
  rx_over_errors. Its flags are not written, so they are not used.

- The DMA engine writes the RX header once the frame ends, so the first
  slot of a multi-descriptor frame may be completed while its header
  still holds the poison pattern. The driver dropped such a slot and
  freed its buffer, which the engine could still write the header into,
  and then parsed the continuation as a frame. Read the header before
  doing anything else with the slot, syncing only the header, as one
  32 bit word so that a header the engine is writing is not seen half
  written. If it is poisoned, give the engine up to 10 us, as some
  chips complete a slot before its header is written. Then stop and
  wait for the RX interrupt raised by the end of the frame, unless more
  slots have been completed than one frame can use. In that case the
  slot is dropped but its buffer is kept mapped and handed back to the
  hardware. If the header of a slot is never written, the frames behind
  it wait for the next RX interrupt, where the driver used to drop the
  slot and parse the next one.

- Map the RX buffers DMA_BIDIRECTIONAL. They were mapped
  DMA_FROM_DEVICE after the CPU wrote the poison, and on non-coherent
  MIPS (BCM47xx) the mapping only invalidates the cache, so the poison
  never reached memory and the driver read whatever was there before.
  The constant 0x45c2 length reported in commit 77dac783f113 ("net:
  bgmac: rate limit RX error messages") was such stale data; with the
  poison in memory, the slot reads as length 0 with poisoned flags.

- Reject lengths below ETH_HLEN + ETH_FCS_LEN or above
  BGMAC_RX_MAX_FRAME_SIZE, and print the bad length. This is checked
  before the frame is dropped for using several descriptors, so bad
  lengths are counted in rx_length_errors.

Tested on an Asus RT-N16 (BCM4716) under OpenWrt with the 6.18 kernel:
three 20 s 950 Mbit/s UDP floods dropped 43120 zero-length slots and 32
bogus-length frames one slot each, without a panic. Local TCP
throughput was 227/250 Mbit/s (rx/tx). Not tested on BCM5301x or
NSP, and no frame spanning several descriptors was sent.

Fixes: dd4544f05469 ("bgmac: driver for GBit MAC core on BCMA bus")
Fixes: 6a6c708469c9 ("bgmac: add check for oversized packets")
Fixes: 752e5fcc2e77 ("bgmac: reduce max frame size to support just MTU 1500")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
v7:
- map the RX buffers DMA_BIDIRECTIONAL so the poison written by the CPU
  reaches memory on non-coherent MIPS
- read the RX header as one 32 bit word and sync only the header
- wait up to 10 us for the header of a completed slot before stopping
- drop a slot with a length of 0 on its own; on a BCM4716 the engine
  completes one such slot, with unwritten flags, after the RX ring ran
  full
- derive the continuation count from the length only for frames flagged
  oversized; the BCM4716 reports bogus lengths with valid flags
- check the length before the multi-descriptor drop so that bad lengths
  are counted in rx_length_errors and printed
- commit message: the panic is reachable by any L2 sender and by RX
  overload alone; the trade-off of waiting for a poisoned header; RT-N16
  test results
- v6: https://lore.kernel.org/netdev/20261123081312.39427-1-rosenp@gmail.com/
v6:
- program UMAC_MAX_FRAME_LEN to the RX buffer size instead of deriving it
  from the MTU, so the MTU no longer filters RX, and remove
  bgmac_change_mtu()
- also derive the number of continuation buffers from the length, and
  set it on every drop path, not only from the descriptor count field
- read the RX header before anything else; on a poisoned header wait
  for the next poll instead of dropping the slot, unless more slots have
  been completed than one frame can use, and never free a buffer the
  engine may still write the header into
- count FIFO overflows and multi-descriptor frames in rx_over_errors
- v5: https://lore.kernel.org/netdev/20261122080257.119640-1-rosenp@gmail.com/
v5:
- read the descriptor count from the RX header before poisoning it when
  no replacement buffer can be allocated, so the continuation buffers of
  that frame are not parsed as frames either
- v4: https://lore.kernel.org/netdev/20261121005009.59491-1-rosenp@gmail.com/
v4:
- program UMAC_MAX_FRAME_LEN from the MTU plus a VLAN Ethernet header
  and FCS, and limit max_mtu to 1514, so every frame the MAC accepts by
  its programmed limit fits in one RX buffer
- check the RX header flags: drop errored frames and recycle the
  continuation buffers of frames that span more than one descriptor
  instead of parsing them as frames
- correct the commit message: lengths just above the limit fit in the
  SKB_DATA_ALIGN padding and were delivered, not panicked on
- AI coding assistant (Claude) used to help analyse the review and
  prepare this version; I have reviewed the result
v3: add a lower bound
v2: replace Suggested-by with description.
 drivers/net/ethernet/broadcom/bgmac.c | 161 ++++++++++++++++++++------
 drivers/net/ethernet/broadcom/bgmac.h |  25 +++-
 2 files changed, 150 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
index 9ef7307edd41..b85c605c91af 100644
--- a/drivers/net/ethernet/broadcom/bgmac.c
+++ b/drivers/net/ethernet/broadcom/bgmac.c
@@ -10,6 +10,7 @@
 #define pr_fmt(fmt)		KBUILD_MODNAME ": " fmt
 
 #include <linux/bcma/bcma.h>
+#include <linux/bitfield.h>
 #include <linux/etherdevice.h>
 #include <linux/interrupt.h>
 #include <linux/bcm47xx_nvram.h>
@@ -350,12 +351,11 @@ static int bgmac_dma_rx_skb_for_slot(struct bgmac *bgmac,
 
 	/* Poison - if everything goes fine, hardware will overwrite it */
 	rx = buf + BGMAC_RX_BUF_OFFSET;
-	rx->len = cpu_to_le16(0xdead);
-	rx->flags = cpu_to_le16(0xbeef);
+	WRITE_ONCE(*(__le32 *)rx, cpu_to_le32(BGMAC_RX_POISON));
 
 	/* Map skb for the DMA */
 	dma_addr = dma_map_single(dma_dev, buf + BGMAC_RX_BUF_OFFSET,
-				  BGMAC_RX_BUF_SIZE, DMA_FROM_DEVICE);
+				  BGMAC_RX_BUF_SIZE, BGMAC_RX_DMA_DIR);
 	if (dma_mapping_error(dma_dev, dma_addr)) {
 		netdev_err(bgmac->net_dev, "DMA mapping error\n");
 		put_page(virt_to_head_page(buf));
@@ -407,11 +407,41 @@ static void bgmac_dma_rx_poison_buf(struct device *dma_dev,
 	struct bgmac_rx_header *rx = slot->buf + BGMAC_RX_BUF_OFFSET;
 
 	dma_sync_single_for_cpu(dma_dev, slot->dma_addr, BGMAC_RX_BUF_SIZE,
-				DMA_FROM_DEVICE);
-	rx->len = cpu_to_le16(0xdead);
-	rx->flags = cpu_to_le16(0xbeef);
+				BGMAC_RX_DMA_DIR);
+	WRITE_ONCE(*(__le32 *)rx, cpu_to_le32(BGMAC_RX_POISON));
 	dma_sync_single_for_device(dma_dev, slot->dma_addr, BGMAC_RX_BUF_SIZE,
-				   DMA_FROM_DEVICE);
+				   BGMAC_RX_DMA_DIR);
+}
+
+/* Read the length (low half) and flags (high half) of the RX header at
+ * once, the engine may be writing the header while it is read.
+ */
+static u32 bgmac_dma_rx_read_header(struct device *dma_dev,
+				    struct bgmac_slot_info *slot)
+{
+	__le32 *hdr = slot->buf + BGMAC_RX_BUF_OFFSET;
+
+	dma_sync_single_for_cpu(dma_dev, slot->dma_addr,
+				sizeof(struct bgmac_rx_header),
+				BGMAC_RX_DMA_DIR);
+	return le32_to_cpu(READ_ONCE(*hdr));
+}
+
+/* Number of continuation descriptors of the frame that starts with this RX
+ * header. The hardware reports it in the flags, in 4 bits. A frame the MAC
+ * flagged as longer than the maximum may have used more, so derive the count
+ * from its length as well. Other frames are not, the engine sometimes reports
+ * a bogus length for a frame that used one descriptor.
+ */
+static u8 bgmac_rx_cont_descs(u16 len, u16 flags)
+{
+	unsigned int descs = FIELD_GET(BGMAC_RXF_DC_MASK, flags);
+
+	if ((flags & BGMAC_RXF_OVERSIZE) && len > BGMAC_RX_MAX_FRAME_SIZE)
+		descs = max_t(unsigned int, descs,
+			      DIV_ROUND_UP(len - BGMAC_RX_MAX_FRAME_SIZE,
+					   BGMAC_RX_BUF_SIZE));
+	return descs;
 }
 
 static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
@@ -429,11 +459,71 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 	while (ring->start != end_slot) {
 		struct device *dma_dev = bgmac->dma_dev;
 		struct bgmac_slot_info *slot = &ring->slots[ring->start];
-		struct bgmac_rx_header *rx = slot->buf + BGMAC_RX_BUF_OFFSET;
 		struct sk_buff *skb;
 		void *buf = slot->buf;
 		dma_addr_t dma_addr = slot->dma_addr;
 		u16 len, flags;
+		int i = 0;
+		u32 hdr;
+
+		/* The rest of a multi descriptor frame that was dropped */
+		if (ring->rx_skip) {
+			ring->rx_skip--;
+			bgmac_dma_rx_poison_buf(dma_dev, slot);
+			goto next;
+		}
+
+		/* Get info from the header. Some chips complete a slot
+		 * before its header is written, give the engine a moment.
+		 */
+		hdr = bgmac_dma_rx_read_header(dma_dev, slot);
+		while (hdr == BGMAC_RX_POISON && i++ < BGMAC_RX_HDR_WAIT_US) {
+			udelay(1);
+			hdr = bgmac_dma_rx_read_header(dma_dev, slot);
+		}
+
+		if (hdr == BGMAC_RX_POISON) {
+			u32 done = (end_slot + BGMAC_RX_RING_SLOTS - ring->start) %
+				   BGMAC_RX_RING_SLOTS;
+
+			dma_sync_single_for_device(dma_dev, dma_addr,
+						   sizeof(struct bgmac_rx_header),
+						   BGMAC_RX_DMA_DIR);
+
+			/* The header is written when the frame ends, after
+			 * the slot of a frame spanning several descriptors is
+			 * completed, and the end of the frame raises another
+			 * RX interrupt. Wait for it, unless more slots have
+			 * been completed than one frame can use. Keep the
+			 * buffer mapped either way, the header may still be
+			 * written.
+			 */
+			if (done <= BGMAC_RX_MAX_DESCS)
+				break;
+
+			if (net_ratelimit())
+				netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
+					   ring->start);
+			bgmac->net_dev->stats.rx_errors++;
+			goto next;
+		}
+
+		len = lower_16_bits(hdr);
+		flags = upper_16_bits(hdr);
+
+		/* After the RX ring has run full, the engine completes a slot
+		 * with a length of 0 and leaves the flags unwritten. Drop that
+		 * slot alone.
+		 */
+		if (!len) {
+			bgmac_dma_rx_poison_buf(dma_dev, slot);
+			bgmac->net_dev->stats.rx_over_errors++;
+			bgmac->net_dev->stats.rx_errors++;
+			goto next;
+		}
+
+		/* Do not parse the rest of the frame as frames */
+		ring->rx_skip = bgmac_rx_cont_descs(len, flags);
 
 		do {
 			/* Prepare new skb as replacement */
@@ -444,32 +534,39 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 
 			/* Unmap buffer to make it accessible to the CPU */
 			dma_unmap_single(dma_dev, dma_addr,
-					 BGMAC_RX_BUF_SIZE, DMA_FROM_DEVICE);
+					 BGMAC_RX_BUF_SIZE, BGMAC_RX_DMA_DIR);
 
-			/* Get info from the header */
-			len = le16_to_cpu(rx->len);
-			flags = le16_to_cpu(rx->flags);
-
-			/* Check for poison and drop or pass the packet */
-			if (len == 0xdead && flags == 0xbeef) {
-				if (net_ratelimit())
-					netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
-						   ring->start);
+			if (flags & BGMAC_RXF_ERR) {
 				put_page(virt_to_head_page(buf));
+				if (flags & BGMAC_RXF_OVF)
+					bgmac->net_dev->stats.rx_over_errors++;
+				if (flags & BGMAC_RXF_OVERSIZE)
+					bgmac->net_dev->stats.rx_length_errors++;
+				if (flags & BGMAC_RXF_CRC)
+					bgmac->net_dev->stats.rx_crc_errors++;
 				bgmac->net_dev->stats.rx_errors++;
 				break;
 			}
 
-			if (len > BGMAC_RX_ALLOC_SIZE) {
+			if (len < ETH_HLEN + ETH_FCS_LEN ||
+			    len > BGMAC_RX_MAX_FRAME_SIZE) {
 				if (net_ratelimit())
-					netdev_err(bgmac->net_dev, "Found oversized packet at slot %d, DMA issue!\n",
-						   ring->start);
+					netdev_err(bgmac->net_dev, "Found packet with invalid length %u at slot %d, DMA issue!\n",
+						   len, ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_length_errors++;
 				bgmac->net_dev->stats.rx_errors++;
 				break;
 			}
 
+			/* The frame did not fit in one buffer */
+			if (ring->rx_skip) {
+				put_page(virt_to_head_page(buf));
+				bgmac->net_dev->stats.rx_over_errors++;
+				bgmac->net_dev->stats.rx_errors++;
+				break;
+			}
+
 			/* Omit CRC. */
 			len -= ETH_FCS_LEN;
 
@@ -493,6 +590,7 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 			handled++;
 		} while (0);
 
+next:
 		bgmac_dma_rx_setup_desc(bgmac, ring, ring->start);
 
 		if (++ring->start >= BGMAC_RX_RING_SLOTS)
@@ -578,7 +676,7 @@ static void bgmac_dma_rx_ring_free(struct bgmac *bgmac,
 
 		dma_unmap_single(dma_dev, slot->dma_addr,
 				 BGMAC_RX_BUF_SIZE,
-				 DMA_FROM_DEVICE);
+				 BGMAC_RX_DMA_DIR);
 		put_page(virt_to_head_page(slot->buf));
 		slot->dma_addr = 0;
 	}
@@ -735,6 +833,7 @@ static int bgmac_dma_init(struct bgmac *bgmac)
 
 		ring->start = 0;
 		ring->end = 0;
+		ring->rx_skip = 0;
 		for (j = 0; j < BGMAC_RX_RING_SLOTS; j++) {
 			err = bgmac_dma_rx_skb_for_slot(bgmac, &ring->slots[j]);
 			if (err)
@@ -1131,7 +1230,11 @@ static void bgmac_chip_init(struct bgmac *bgmac)
 	else
 		bgmac_umac_cmd_maskset(bgmac, ~CMD_LCL_LOOP_EN, 0, false);
 
-	bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + ETHER_MAX_LEN);
+	/* Match the RX buffer size. The limit includes the FCS. Longer
+	 * frames are not discarded (CMD_RX_ERR_DISC is cleared), they are
+	 * flagged and continue into further RX buffers.
+	 */
+	bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, BGMAC_RX_MAX_FRAME_SIZE);
 
 	bgmac_chip_intrs_on(bgmac);
 
@@ -1263,14 +1366,6 @@ static int bgmac_set_mac_address(struct net_device *net_dev, void *addr)
 	return 0;
 }
 
-static int bgmac_change_mtu(struct net_device *net_dev, int mtu)
-{
-	struct bgmac *bgmac = netdev_priv(net_dev);
-
-	bgmac_umac_write(bgmac, UMAC_MAX_FRAME_LEN, 32 + mtu);
-	return 0;
-}
-
 static const struct net_device_ops bgmac_netdev_ops = {
 	.ndo_open		= bgmac_open,
 	.ndo_stop		= bgmac_stop,
@@ -1279,7 +1374,6 @@ static const struct net_device_ops bgmac_netdev_ops = {
 	.ndo_set_mac_address	= bgmac_set_mac_address,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_eth_ioctl           = phy_do_ioctl_running,
-	.ndo_change_mtu		= bgmac_change_mtu,
 };
 
 /**************************************************
@@ -1559,8 +1653,7 @@ int bgmac_enet_probe(struct bgmac *bgmac)
 	net_dev->hw_features = net_dev->features;
 	net_dev->vlan_features = net_dev->features;
 
-	/* Omit FCS from max MTU size */
-	net_dev->max_mtu = BGMAC_RX_MAX_FRAME_SIZE - ETH_FCS_LEN;
+	net_dev->max_mtu = BGMAC_RX_MAX_MTU;
 
 	bgmac->in_init = false;
 
diff --git a/drivers/net/ethernet/broadcom/bgmac.h b/drivers/net/ethernet/broadcom/bgmac.h
index 6fee9a41839c..5188911cd198 100644
--- a/drivers/net/ethernet/broadcom/bgmac.h
+++ b/drivers/net/ethernet/broadcom/bgmac.h
@@ -2,6 +2,7 @@
 #ifndef _BGMAC_H
 #define _BGMAC_H
 
+#include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 
 #include "unimac.h"
@@ -330,8 +331,21 @@
 						 BGMAC_RX_FRAME_OFFSET)
 #define BGMAC_RX_MAX_FRAME_SIZE			1536
 #define BGMAC_RX_BUF_SIZE			(BGMAC_RX_FRAME_OFFSET + BGMAC_RX_MAX_FRAME_SIZE)
+/* Largest MTU whose VLAN tagged frames, FCS included, fit in one RX buffer */
+#define BGMAC_RX_MAX_MTU			(BGMAC_RX_MAX_FRAME_SIZE - VLAN_ETH_HLEN - \
+						 ETH_FCS_LEN)
+/* Most descriptors one frame can use, with a 16 bit length */
+#define BGMAC_RX_MAX_DESCS			(1 + DIV_ROUND_UP(U16_MAX - \
+								  BGMAC_RX_MAX_FRAME_SIZE, \
+								  BGMAC_RX_BUF_SIZE))
 #define BGMAC_RX_ALLOC_SIZE			(SKB_DATA_ALIGN(BGMAC_RX_BUF_SIZE + BGMAC_RX_BUF_OFFSET) + \
 						 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
+/* The CPU writes the poison into RX buffers, it has to reach memory */
+#define BGMAC_RX_DMA_DIR			DMA_BIDIRECTIONAL
+/* RX header len 0xdead, flags 0xbeef: not written by the hardware yet */
+#define BGMAC_RX_POISON				0xbeefdead
+/* How long to wait for the RX header of a completed slot to be written */
+#define BGMAC_RX_HDR_WAIT_US			10
 
 #define BGMAC_BFL_ENETROBO			0x0010		/* has ephy roboswitch spi */
 #define BGMAC_BFL_ENETADM			0x0080		/* has ADMtek switch */
@@ -363,8 +377,6 @@
 #define BGMAC_CHIPCTL_7_IF_TYPE_MII		0x00000040
 #define BGMAC_CHIPCTL_7_IF_TYPE_RGMII		0x00000080
 
-#define ETHER_MAX_LEN	(ETH_FRAME_LEN + ETH_FCS_LEN)
-
 /* Feature Flags */
 #define BGMAC_FEAT_TX_MASK_SETUP	BIT(0)
 #define BGMAC_FEAT_RX_MASK_SETUP	BIT(1)
@@ -426,6 +438,7 @@ struct bgmac_dma_ring {
 	u32 index_base; /* Used for unaligned rings only, otherwise 0 */
 	u16 mmio_base;
 	bool unaligned;
+	u8 rx_skip; /* Continuation slots of a dropped RX frame */
 
 	struct bgmac_slot_info slots[BGMAC_RX_RING_SLOTS];
 };
@@ -436,6 +449,14 @@ struct bgmac_rx_header {
 	__le16 pad[12];
 };
 
+/* bgmac_rx_header::flags */
+#define BGMAC_RXF_DC_MASK			0x0f00	/* Descriptors used - 1 */
+#define BGMAC_RXF_OVF				0x0080	/* RX FIFO overflow */
+#define BGMAC_RXF_OVERSIZE			0x0010	/* Frame > max frame length */
+#define BGMAC_RXF_CRC				0x0008	/* CRC error */
+#define BGMAC_RXF_ERR				(BGMAC_RXF_OVF | BGMAC_RXF_OVERSIZE | \
+						 BGMAC_RXF_CRC)
+
 struct bgmac {
 	union {
 		struct {

base-commit: fdb6fcabdbb8247f1647d54fb1b9dc3575d7fcc8
-- 
2.56.1

