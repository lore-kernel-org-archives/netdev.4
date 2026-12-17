Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514876;
	b=DcKGoE3W8w02YCkZXcjJkxN7ClBNQ/ciSgBJ8mGWCa2Gcp/Ch079KgXhlUrTf2ALHqO+
	 ozF48P7SU8jL8mujPY4NjLuLlFZM28ZJj+SyFuV82mexyAwqhuz3uesIms2CrMeo3WT5J
	 EwHKsPdAmHcmvdNd8MwdhrFxOdNhqIRPH3vioabC8S3r8VtVm69vnixx41096i+dk7Yq5
	 taqIhSDETfrj6UKDhm3tahftZNNKrmau37fZ0Jzd72fjfwiRbwxHaSkqHktupgDuxP15H
	 YP8YtgnveDGP8p9T99JXHM7Xtun5Y3upLwdqoMDSSNj1j894pLecvAURNFTFD7zLKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
	b=yPpGfXbYDyGfAgIbH37MNHvRgc+p0gXLUZhcSfBskVeHvgUpG98v8M3+i6+HfwKxEpoc
	 d/aDXYw0kS7xdu+96LbBOzvi6NQUCPrVOR/aOFjnWlK1ITtfoyog4gWdZ9ZCQClsOGSRH
	 giORMYz2y3fO2PcKDO/vs8Rir9pDh+NdYZ/mRKFel481wSYUJyiMD0rp9T7SAMygEOiXc
	 qCXmI2QhANpAnF4p1Ok+4sHDvzeOU67aU+coV3fBxebBAux4xa1UMK/aghgXTbRam3kCX
	 pHp382+HDAvmBnxXndV3T2oYbSk2tns+WHYEK11bdh0RMpmSugOT4CCvF85ofAprh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y0gjhKxJ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586E8606A6AE
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586E8606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=Y0gjhKxJ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so10018845e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514875; x=1798119675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
        b=Y0gjhKxJvOCmTfbqRQA5h/UZK41TwwelsaSn0v7MSJC6psNTNBALSCo9LQBcet56Pf
         pOtHiV/aAg7hhHa9QyXVvI4uExIC+7S0/WJvk1MKTraX0x3yF5BIPgGcJnNWr7NdqRSA
         hkbmEmkwi4ex8N3cpOBsoIXsZ+bVc5cQj5IMY54vjG5Irt5SRt1OC3rONnKrvEu9sdGa
         Hp6QrYNWwp7k5ohFu3n6EFhE6B31zOnWgwMDqf1x11T8RzfPIcpOiJXq4yV0IWADdPZ4
         h5XX03AMMG+efZ0urAakD1ARvIecNjzfHcPws+/Yj9R0PSpBJNqtYUB33MILqPoHFA7U
         /vaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514875; x=1798119675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r9mWMzNJiksn+ZajE3KqrjeaNbWM0qa8eEpBsxEwVwI=;
        b=VXrqgmK+y2JwaFvoFtOmIpDD6dZeYaadj8YXOIHFU3S1SyfXQPioFtRlVbu9wKx09E
         HpfECfl4cdR+Ikm0ehCgyCuZGN4hY3gy0YzBeSCsXYVzWE9sCjnp0wGUgDkwkHUjaADh
         HPNqr+rNRHsoMG7GX3s7fzSOijuOxhjuzsoixuvSTyJkLVOwTBuU4a6zTbB0OgnC28nC
         oDBqTk5+ioBqqNL/hk1QK3rVJnfbHsnnyZwByWvuT8PCBozAwk7q5gzXE0jHauqRfVf3
         XQpuXiZvzkCybbY12X4AlFvJZ1T2LDRjJgG6a4Qt5QZ9OACVyFIQaihSK05U5EoDQGpC
         pQkw==
X-Forwarded-Encrypted: i=1; AL+hErFvk7eDGOo4MVW8sMi6f+NOLD7OF+sxu1umLSSU29eCozvz+AP9SiGXSVGaVFJmnkeDHcJqsHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdRM0r8Ns+Jz35kMmyvkb3Le8eSg5Tvp0PWcHmTvNU2856m1Td
	mPD55/xKA8XQhekv5ZRTmePgM5X0M2F8/DRlndsDNM9aw5b0ZmQFWgUl71TMBR++y1Q=
X-Gm-Gg: AZFdTZen5dAHxqFfE/IFSOQ4KSuJPWxY7/18kcp4Yan+9tVh7i+LSqyYRn3QUe46HGz
	XTRBNrADmWUOmBY5rxHJzkQIt+ECVLDAcYWz4QucSz2l4GDng/G01gh4JUaq3dUaWFhOtynjbnm
	ZpNKLPCqqZ66mQUyVLQG4rVVl1zOyK80U/6nnsAwDo1DBPvjV/iKe0pzhPKTutBIxM1m2kELovj
	IGUQ4XhLnUkP/g8mAEg6IveMMpfFAkWT5owhz6FSNTlk2cbgYMv7PuMiAYGEpN7WVmlGHcul4t/
	1LQoeFUOc6ly1gdWCdCIEJE8Z1dMVrjZ208C+FmIQj3BvoxaujMFzWr80tTSE4roVX/mg74x3fq
	t17oNel39f61GPt/M1Qbte2zTmi7R5+oULSR6uSfvhLgjLcZJaqneqbdC23kjILqqcwX3mcJpxR
	56FAECJLHSwZ5HA0TAC5V2qrgfBm9vM9A0FaLJDD/0lbKUU/VCRlYdlXB3K91YxCIrhACHYzyLb
	VKMEoUXcn36O/8i3PB2LdWeF4f2U/vNWOptzr2CteKyeN64Ldec3hoHZAkSeLdRS496vstm3ShP
	mCfIMZ952Hmvvu/FJ+TO7m3WqJjAeJBOzzts7CwzW/WYhIL50DmhZQaZfxUPxeJfkHEfJFFW+w=
	=
X-Received: by 2002:a05:600c:524f:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bd9e10c444mr32710065e9.8.1797514874660;
        Thu, 17 Dec 2026 05:41:14 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm12869980f8f.58.2026.12.17.05.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:14 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 07/12] bpf: query XDP multi attachments
Date: Thu, 17 Dec 2026 15:40:57 +0200
Message-ID: <20261217134102.1002987-8-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Report the multi links of a device in execution order through
BPF_PROG_QUERY with BPF_XDP_INGRESS, in the same format as tcx and
netkit. Native and generic XDP cannot be active on a device at the same
time, so the query takes no mode and reports the one that has multi
links. The legacy program is not part of the query; rtnetlink reports it
as before.

A new link is visible to a query as soon as it is attached under RTNL,
but bpf_link_settle() only assigns its ID afterwards. Settle the link
before releasing RTNL, as tcx and netkit do, so a concurrent query
never reports an attached link with ID zero.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Report only the multi links and take no mode in query_flags.
   rtnetlink already reports the legacy program, replacing it did not
   change the revision, and native and generic XDP cannot be active at
   the same time. This drops BPF_XDP_LEGACY_PROG and the patch that
   factored out bpf_mprog_query_member (Alexei)

Notes to Sashiko:
 - copy_to_user() under RTNL can stall on userfaultfd. Pre-existing:
   tcx and netkit queries do the same via bpf_mprog_query().
 - revision is written without checking a short attribute size. Same
   as the other mprog attach types (see 21c4b99b27f3): BPF_XDP_INGRESS
   is newer than query.revision, so no older caller exists.
 - The revision restarts at one when the chain is recreated after its
   last multi link is removed, so an old expected_revision can match
   again. Same as tcx, which frees its entry and bundle when no program,
   link, ingress or clsact qdisc uses it; documented in xdp-multi.rst
   (patch 12).
 - The BPF_PROG_QUERY description in the UAPI header does not mention
   target_ifindex. Pre-existing: it does not cover tcx and netkit
   either, which also query by ifindex.
---
 include/linux/netdevice.h |  2 ++
 kernel/bpf/syscall.c      |  4 ++++
 net/core/dev.c            |  3 ++-
 net/core/xdp_mprog.c      | 22 ++++++++++++++++++++++
 4 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index c04673d8726b..fdc3dae1bdcd 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4460,6 +4460,8 @@ struct sk_buff *dev_hard_start_xmit(struct sk_buff *skb, struct net_device *dev,
 
 int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 			struct netlink_ext_ack *extack);
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr);
 u8 dev_xdp_prog_count(struct net_device *dev);
 int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf);
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 250e7a9cf602..ddcf2688aae3 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5088,6 +5088,10 @@ static int bpf_prog_query(const union bpf_attr *attr,
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		return netkit_prog_query(attr, uattr);
+#ifdef CONFIG_NET
+	case BPF_XDP_INGRESS:
+		return bpf_xdp_prog_query(attr, uattr);
+#endif
 	default:
 		return -EINVAL;
 	}
diff --git a/net/core/dev.c b/net/core/dev.c
index 6729cd44e376..34fba465a416 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -11071,15 +11071,16 @@ int bpf_xdp_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
 	else
 		err = dev_xdp_attach_link(dev, extack, link);
 	netdev_unlock_ops(dev);
-	rtnl_unlock();
 
 	if (err) {
+		rtnl_unlock();
 		link->dev = NULL;
 		bpf_link_cleanup(&link_primer);
 		goto out_put_dev;
 	}
 
 	fd = bpf_link_settle(&link_primer);
+	rtnl_unlock();
 	/* link itself doesn't hold dev's refcnt to not complicate shutdown */
 	dev_put(dev);
 	return fd;
diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index ee9ca95ff1a2..15f3b62bcabb 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -424,3 +424,25 @@ bool xdp_mprog_destroy(struct net_device *dev, enum bpf_xdp_mode mode)
 	xdp_mprog_remove(dev, mode, chain);
 	return true;
 }
+
+int bpf_xdp_prog_query(const union bpf_attr *attr,
+		       union bpf_attr __user *uattr)
+{
+	struct net *net = current->nsproxy->net_ns;
+	struct bpf_mprog_entry *entry = NULL;
+	struct xdp_mprog *chain;
+	struct net_device *dev;
+	int err = -ENODEV;
+
+	rtnl_lock();
+	dev = __dev_get_by_index(net, attr->query.target_ifindex);
+	if (dev) {
+		chain = dev_xdp_mprog(dev, XDP_MODE_DRV) ?:
+			dev_xdp_mprog(dev, XDP_MODE_SKB);
+		if (chain)
+			entry = rtnl_dereference(chain->entry);
+		err = bpf_mprog_query(attr, uattr, entry);
+	}
+	rtnl_unlock();
+	return err;
+}
-- 
2.47.3

