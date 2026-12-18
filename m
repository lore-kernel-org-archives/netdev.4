Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552845;
	b=s8qyoLA+MklYGhot/EgkGe/C2PaWxjxNY1IQIHmJ1JeTEFiLhwlnoJVCCiLwvWDuEfeS
	 mMIZa0NxKz6ot1+73dgM340l5XIM0maVr83QpEfDqHojryXumwMrJuix3iIsVdYlaCHP8
	 jkGmOYMYmP5dRBQIZ+bz6P5LmSjyUStsO1oRSDOQUPaVXIrhjVsGwzLCTrUjz3HdkrcZt
	 A/1uV3Ck1DoMngXyrfMeAWn4d3OWDYenDNAgZOcb0Y/mJv76xNUuY4+2/3d/ybGrw94oa
	 8Wm+0baAGJOcluYiVZYHmnMRluyTqrM3HdCDFd3L+qhibXDSpuNp+j+7JVzMg4TJhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552845;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Y3ZAG505jzjgdz0YHNyxroAuecWj2vSNJ14LtWXRwJw=;
	b=lzFVtI667JCnkzoA89obCvNQzp2t25xHeTWQvOX5pe1q33y3qIslEKzBKKmiA4tVSZ5p
	 JdTFcIfr2XgiDxq2dNV4u/HsYYIbeAvzcLVhhWMwRG8KKty2MeqU6pFpXD2huBNCZvMMj
	 CGYUGJ/76sqP6104WLIE18iu3S4KrxgM/uFnpxUgDro7FMcVzssOjQi0r/CnMYPlTNIwT
	 uYz7yBvm2xA+aZZwE5/SXEdeMAj4ZtSKeAq1/xs8pUpuOgJsHP0R8Kjb+Vjl9ciuXjZdU
	 m+PuNNSbZLn5YNlBefSf10cg6nVbMiq+8iZ831O9VDUICDUVfJoYYpOyrxZjdOHYyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hrwb27E0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286A7606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 00:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hrwb27E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797552844;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Y3ZAG505jzjgdz0YHNyxroAuecWj2vSNJ14LtWXRwJw=;
	b=hrwb27E0kWTcQJlUWQMAFvp1/SvSjOUr3nT+9W2GC2orKlV0mPZwqCotk60MhFAunV/zDo
	WyRhORy4BHKCGmoKihrFY4EfMj7GdWNawRo+3BexHJevwqr6KmcKHfLMFY3BbE615QZ5XH
	iUtAu8rgMWimT9Ewk7QkasBOvdrQfrM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-189-m9fsEpbvPTKh1daVIzlOuQ-1; Fri,
 18 Dec 2026 00:13:59 +0000
X-MC-Unique: m9fsEpbvPTKh1daVIzlOuQ-1
X-Mimecast-MFC-AGG-ID: m9fsEpbvPTKh1daVIzlOuQ_1797552837
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 65EA319560AA;
	Fri, 18 Dec 2026 00:13:56 +0000 (UTC)
Received: from mschmidt-thinkpadp1gen4i.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5E0D51956086;
	Fri, 18 Dec 2026 00:13:52 +0000 (UTC)
From: Michal Schmidt <mschmidt@redhat.com>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	tirthendu.sarkar@intel.com
Subject: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx ring
Date: Fri, 18 Dec 2026 01:13:50 +0100
Message-ID: <20261218001350.424270-1-mschmidt@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
xdp_buff armed ("if (!size) break"): the remaining descriptors of a
chained frame are processed in the next poll, so an armed
rx_ring->xdp_ctx.xdp across polls is by design.

If the ring is torn down while a packet is pending (ifdown/ifup,
ethtool -G, MTU change, PF reset), i40e_clean_rx_ring() frees every
Rx buffer page - including the first buffer of the pending packet -
but leaves the armed xdp_buff pointing into the freed page.  The
reconfiguration does not clear the pointers either: xdp_init_buff()
only resets frame_sz/rxq/flags.  The first frame received on the
rebuilt ring is therefore misprocessed as a continuation of the
phantom packet: i40e_add_xdp_frag() writes skb_shared_info state
into the freed page and i40e_build_skb() constructs an skb over it,
producing a use-after-free:

    BUG: KASAN: use-after-free in i40e_clean_rx_irq [i40e]
    Write of size 1 at addr ffff8882973816c2 by task swapper/2/0
    ...
    kernel BUG at include/linux/mm.h:1189!  /* page_frag_free(),
       VM_BUG_ON_PAGE(page_ref_count(page) == 0), from skb_release_data()
       of an skb built over the same freed page */

observed with KASAN twice in two runs of an ethtool feature-toggle
test under traffic, and reproduced on current net/main (v7.4-rc6)
with an instrumented driver: the armed xdp_buff surviving
i40e_clean_rx_ring() and the misprocessed first frame afterwards
are directly observable within a few ring teardown cycles under a
flood of chained frames.  A self-contained reproducer and the
instrumentation are available at
https://gitlab.com/mschmidt2/repro/-/tree/master/RHEL-156006.

The sibling ice driver handles this state in ice_clean_rx_ring() by
returning the armed buffer before draining the ring slots.  Do the
same in i40e: xdp_return_buff() consumes the page references the
pending packet holds (the head and the registered frags), so the
subsequent __page_frag_cache_drain() of the same slots returns them
to the allocator exactly once.

Fixes: e213ced19bef ("i40e: add support for XDP multi-buffer Rx")
Signed-off-by: Michal Schmidt <mschmidt@redhat.com>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..0fa7b0ce66a6 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -1470,6 +1470,19 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
 	if (!rx_ring->rx_bi)
 		return;
 
+	/* Return the buffer of a multi-buffer packet whose remaining
+	 * descriptors were never processed.  i40e_clean_rx_irq() can exit
+	 * mid-packet ("if (!size) break") and keeps the state across polls
+	 * by design; after this function frees the ring buffers the armed
+	 * xdp_buff would point into freed memory, so drop it first.
+	 * xdp_return_buff() consumes the pending handoff references so the
+	 * slot drain below returns the pages exactly once.
+	 */
+	if (rx_ring->xdp_ctx.xdp.data) {
+		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
+		rx_ring->xdp_ctx.xdp.data = NULL;
+	}
+
 	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
 		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
 
-- 
2.56.1

