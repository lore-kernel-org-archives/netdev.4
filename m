Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571495;
	b=JKX/pXhC35MaphMiq0ZuTuQaTEWpx4paqP65w58gJ58C6UiVh3MCamTL7ppngO1fXIeA
	 PwJQDUmsW5ybevd/B9nAnHXpAKlyXCDHoVdtmQUtoX9DpfyFcSyu0uu+BP5mvPiNly+ik
	 PVkUuq8tFuh55GegFnFIG7lgxYWcxitvhGcwQc5K8HJ12/hqNUA2NmJRl+r0oV2yPg8pC
	 8kGJOdggFuGgvU15pPiUqH3eWZyrf3wZkJPKyL0tHm/quvRuIl61CBVvchqauV1gV+wBy
	 OEHL7hBE2gVfEIpoZS5S0GyqAQwAx5qQMcCc99Szpcdo6nUfGy9F/znBMFYfsuJr7vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nw5s3jnKdm8Cpv4xLqqy1Ry8EkNDzHVJqNUvuS6RCtk=;
	b=0A5jOxphJ21Tee0K5ivQdjwNeASMxlo1vEZy0yctzxHcnF9+YMC2yg75IHp+Wdskx7IS
	 sweWpadTqci3SOjQ26Y2uhQDLzvB8lxrKLDpWd4ENCELp7Cwq73gq/GfidQjoNDpHQCNM
	 V+yqMYPXmeKmcmWInAUelZZhwRqoiqFNDlKyVSx+LWN79t2DjYzEe2TDVzhwHHyAW+JHA
	 86m3OE6bpCjYZuGtW+Wj6pq13UcT/L0w/g7hLPZRWE1EJi57j6rRP5aNOBi5fuCX/qkwv
	 dqbZqEoXc+hciaPslnRp6uuyt4wRvEwFtqCnj/MlUO8/gy7ElNMQHme7YwVREQz9fTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hmXzuv3Y;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79E5606A683
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hmXzuv3Y
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b084a5172so25095785a.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797571489; x=1798176289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nw5s3jnKdm8Cpv4xLqqy1Ry8EkNDzHVJqNUvuS6RCtk=;
        b=hmXzuv3YwcQ5JQws3js3vSsgO1SUbHIpvNTmVUtjTbHBWlpJmlaP/Y0pnrgQ1HQjZf
         YCHUJYGtNEzzk2gg/o4UeREiwZaFr3aaz24SpYdsvacntrNp1O8MUtZZwnFbTBJNq5AV
         tnEj3OALxyiQdybmSW51DzpNShdg11YGRS7aTcWvnkHuhZhl66dl1lSBSqT0330Oasar
         aYpcFSjQGwgAIghhbZynj2bQRWuqHMgyAD4HlXcrrGZ6oaHo0qUEhAz4xsYWMvAYgAfW
         Lc94okiVmpE40SWszWtoXQWSPNjhM9JVTQQ0RUqgcoTV5aU+noZBzsM2ASycWIPzAsZh
         NvkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571489; x=1798176289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nw5s3jnKdm8Cpv4xLqqy1Ry8EkNDzHVJqNUvuS6RCtk=;
        b=c79rqzO+w0Pe8/abu0y1E6K91vQOuAIhQrfCDzdlSaMp0Tt0gzt6mgBrStJbyPeosJ
         Tseuf0J/br9R4KiNFjrAgcERTlG89fPNMwYlOMmWStvZWxi1BtMSVV+mOQR++I7T6QXG
         o6ffl3QcnbF1X1xYiCFmK3/kdquuRVCid3E26cVOaOsBHfrVKSejlpmSCzNcaNayWZOr
         kFi3Gt2VNEBnqctaZ31M/rouYgyo07Be6WshO1zb3NoelLWTFoTEzbAajrtqzROAmXP3
         TDW41RKpUbGYPqF1mFQCDZtQoQSLat0aATWzNfy243BxOeucSi2EPxK7tj5Pb89UCUz9
         GJzA==
X-Forwarded-Encrypted: i=1; AL+hErHCC8znUA95IfOIub3A26g+ylaerU6BZyPqagZIjLxt20TKqJH9IofcbHQpNBnii+VVkHHfJEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNz35u6Jgjzo58G1IfCXtNws2PP3Zjw1FYtkt61sovwDNUtTYp
	7FvDecjhHmPfIBZT5YrmaaYYVOT0gSLa3glOyupwS8JgDqi2oppFfr2LDz9GlKFy43fb
X-Gm-Gg: AZFdTZcCgQb1YsbTBA5u/BQQU/pCMGUotANEEMs+xiQU6HFG+BpXgsvUDG8R6SipS9S
	+4G/3eyfPICQwKjPZtJZfHuMe71dlRZZ2l9vin+6anL+CHYpqBK47p2vyuTAwY+qflhDtoHia9c
	22mKWqCAAj/UK0NgexPBSVJ7/VqEQknkYC1Sndp7+Zs+QzNdV/8xWashNlunCY7RaYSldGbv88H
	qPg0yZrZPa1VBdNchefAx6+06jZURVjLzta8IUs/2+Cas/kLFU/Lk3CyeaDzTGk7sREm6gJZrRu
	qsjqRl19uBSoYvUOdeuXecMURbOkcAhAHJftpRhPD0ECYwuMWAa/TrjZ8iL3hq2/Auu4yUrXjXq
	ZMNiM6SN/8CG4h+bCB+5W1YsksXyeqdpH0IW1FYuMW2ZwLZUlpRhyzQEY8xVm3956VnEXjK2rwk
	s+7pBbCji1Ir7tAl/OlELK2SUy4BbGnutpqSHLmsaGpfcuX8KVxirTIVTDtVQja8LOdZgYelblw
	PmUENpX+FzjpdUdAglzn/sjHQuqS0qeQHuvp/qy95Q8V6Dgc912zw8S17+27DPVsLMcVkB2LVvn
	QVCsGMeuu9IFVTI+OBp92w3szZp0C8Gwh7PAa6uxF12XmrKeDPQenA==
X-Received: by 2002:a05:620a:2119:b0:94c:b836:6ba8 with SMTP id af79cd13be357-94f0c2d790amr769718285a.0.1797571489567;
        Thu, 17 Dec 2026 21:24:49 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm585924585a.23.2026.12.17.21.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:24:49 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net] net/sched: cls_api: erase block->ports using insert-time ifindex
Date: Fri, 18 Dec 2026 05:24:48 +0000
Message-ID: <20261218052448.2344143-1-xy@heapracer.io>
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
Content-Transfer-Encoding: 7bit

tcf_block->ports is an xarray storing non-refcounted struct net_device
pointers keyed by dev->ifindex. tcf_block_get_ext() inserts an entry
using dev->ifindex, and tcf_block_put_ext() erases it using the current
dev->ifindex.

During a network namespace move, __dev_change_net_namespace() calls
dev_shutdown() (dropping the device's Qdisc reference via qdisc_put())
and then updates dev->ifindex to the new ifindex. If another reference
to the ingress/clsact Qdisc is held across dev_shutdown() (for example
by a concurrent unlocked filter request taking a Qdisc reference in
__tcf_qdisc_find()), the Qdisc is destroyed and calls
tcf_block_put_ext() only after dev->ifindex has changed.

xa_erase(&block->ports, dev->ifindex) then targets the new ifindex
instead of the original insertion key, leaving a stale net_device
pointer in the shared block's ports xarray. Once the net_device is
subsequently freed, walkers of block->ports such as
tcf_blockcast_mirror() / tcf_blockcast_redir() dereference the freed
net_device, causing a slab-use-after-free.

Store the insertion-time ifindex in struct tcf_block_ext_info and pass
it to xa_erase() in tcf_block_put_ext(). Because the Qdisc retains a
net_device reference until after ops->destroy() completes in
__qdisc_destroy(), the entry is erased before netdev_wait_allrefs_any()
can release the net_device.

This issue was discovered by an AI-assisted code review agent and
validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
without kernel modifications or error injection. A standalone reproducer
is available and shared separately in private with the maintainers. The
fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
kernel; kernel selftests were not run.

Fixes: 94e2557d086a ("net: sched: move block device tracking into tcf_block_get/put_ext()")
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 include/net/pkt_cls.h | 1 +
 net/sched/cls_api.c   | 6 ++----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 9382405b2bab..99b0039175f3 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -32,6 +32,7 @@ struct tcf_block_ext_info {
 	tcf_chain_head_change_t *chain_head_change;
 	void *chain_head_change_priv;
 	u32 block_index;
+	int dev_ifindex;
 };
 
 struct tcf_qevent {
diff --git a/net/sched/cls_api.c b/net/sched/cls_api.c
index bd0d635fe3fe..87336583352f 100644
--- a/net/sched/cls_api.c
+++ b/net/sched/cls_api.c
@@ -1520,6 +1520,7 @@ int tcf_block_get_ext(struct tcf_block **p_block, struct Qdisc *q,
 			NL_SET_ERR_MSG(extack, "block dev insert failed");
 			goto err_dev_insert;
 		}
+		ei->dev_ifindex = dev->ifindex;
 	}
 
 	*p_block = block;
@@ -1565,12 +1566,10 @@ EXPORT_SYMBOL(tcf_block_get);
 void tcf_block_put_ext(struct tcf_block *block, struct Qdisc *q,
 		       struct tcf_block_ext_info *ei)
 {
-	struct net_device *dev = qdisc_dev(q);
-
 	if (!block)
 		return;
 	if (tcf_block_tracks_dev(block, ei))
-		xa_erase(&block->ports, dev->ifindex);
+		xa_erase(&block->ports, ei->dev_ifindex);
 	tcf_chain0_head_change_cb_del(block, ei);
 	tcf_block_owner_del(block, q, ei->binder_type);
 
-- 
2.43.0
