Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832822;
	b=zt7EDczR1vLTMQpeaNh9ZalGJwye024iCxLgtv8ll/sUgHwkYnTvSziaiIvoLMEgAIWi
	 hrZA7f7uVnjWbfowZhiPFoLI8Q4f7iF++B6LlBHLcfHc0wfajIkR1dIqn2VBKF/lEKioi
	 8xuCdVLvWpiiQZy1TbByyzaeIrTaeArwJWF0vLeAW1HXBWCUYVx0s+QSNche0o3Y9SOSy
	 NC/AEXr7qsbTe4Pku0KkiJUjfUHwPu9rm/WJ0GnFeqR4FuqtP5deyzyX78TX19LdJehXE
	 wD7byWCP7xVSok9nOVbMGYo4VrHB/46blVZiKv+Pwp/TbRKrziXrbvsKB32LL/A/dPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
	b=MsJWgs6hYb315GXw37B1GB8Rm2fLM/QPZitXLNDfRl95OCeeJN0+Hcj/OIY7eJN/uM+/
	 KZuMMTF46QFJqG9AkdIl3sO/kEQz10UtOcSYIUC4OiMHRtE2vMf5HgugY6NKU418Y05jI
	 63ghRt8mUr32JNmQyhvSgrqUp4/PUnJ/VMlE1ipFXEB+B+ODCDYMaymuXgmnVjDMAtbSp
	 sRL+Yx4lz+rUqcMGyqTyLSXfqXTzDKyl6paf2REZ2biTNdb/VYEQ9Lp0be/sHntyvuIhQ
	 GjrPsedvjXWbqlFPfb2zDC0wUEaXCrqW8lr1k51WNXqq8MYFptYCC9WtK2x9HCO5TNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rY9bGS0R;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F3B606A687
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F3B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rY9bGS0R
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so6321039e87.2
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 11:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832820; x=1799437620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
        b=rY9bGS0RLpRS2/5x4Pp2Qy45iTQgHCIv3TrX4SvyPrvjyCVqHe70EESLmJk3IPbO2A
         e7Hewi9JDDsWYpKfK7/He4WgHzasD+IDvHhn/ltjh8lrceVWc6rRFM8026zySStsGISg
         H3hxkUCxTincwbeUYIGfpsvYvpl1w4Q7DRkjJzLMawABNg0wlJd5P81IX4Zpi8iq2j/Q
         P4VAVuieMqgu5wmmEsOnUX6J1LFoXVcp+vgvv9HFQ93kjkwqlfJ9xR0bNV+EcQukdZmz
         7rnRjiVDRMUTMeOQ1x8mNG70EPMf9V26TPTWzS9nMsUfosjYyDhFxtyM/CbSc3G+FMoC
         nxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832820; x=1799437620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n72ianYZSjlW8+ezJpICyCBNehqbgfgetzUBp3jAe64=;
        b=fZOTa1XubDduQS2j9x0MZO3Y33WKR0sV32gH9vkavdxugdTJXSX3I5Pv03/v0t7FXk
         28DzKS1sXLZYJik4U0daCERFjhz2BCXBg53+hBs0GVFkTO0hbn0LNijVgbBw33KTpjBG
         93x5QiEC+DZX6blN4JkN16H/eOszVjY/nZw20vxS9Y/0e5WC8SDVWESYFctp4FndHYwf
         bl+MSSSnx3eUhnghP95hleJYvJ2hiPvgtpm3EWrqwaDQ9TD28O5sohS41y2gqc31HeNk
         EU2jDxm4QIDGRDjVXvQQrjAirurYYbZwphn1yF5hEfNk4qgiPWb/GtkuS/GuToY3lrj1
         sl/Q==
X-Gm-Message-State: AB4q+uEYvkY4R2vDELq7y2sHZYJy328K5cC8X7yBNNF96DO2Wv1BCcCp
	q8yQ21WRhkuFdqr+/GEqgoLnvPd5IvDXEZKcV9w4rJHvspudhthD89v9Ehq/HAj1
X-Gm-Gg: AZFdTZezM1XWGHAO6+kHyZY8nxbLRUVBYRB16a86hfJk6MEs2QcITGdNKZYFVGl35Gy
	ikjE3l88cw4kjI+rt7abE4Ss82Yl8rz8tw2Fw0wZ0WSC8bkcjTIO6BhO69anE4gwvf5xg/Tjf6x
	+XCJf5ohfHRRlFAJZCxV6JV7tmtb7BqyM20pgpOA0DIdSuSAcBkcvubxdryzFjGWUEMUTwTcbDM
	+CGNImDX/D+6eIssl+aQYhqRiDwi9/uQKr6VusVDk1fBIgStD74YRl1iDvp9+RG5ebMyKj4FB7K
	PQ0VNj8EvsZYjj6My80K+mrMEyWi3ClwNKcPrK8dwIu9V6auaodsfaAJiJl/98PLpEY4yO6cA6G
	WtmF6mlx7nO75OhPVqyTNIVg9tBxdXw66d5T8WQDp9INND4omuyjzlLcdjDQLrKXBmDtseU2jt6
	0vZjyDNSIu/smsV605a2Q6isPZ/e8U3Bzeer11j7lVQEj1Z1q6PIcY5s5SXopTytBSNM3VJSnNj
	pgm/yucIzkkIF74i4cEm/gG/w8bCm8lDoUm0j4GykzJIFH091IWq/gPMvBVkTbkmeXDspphISAK
	PiDcf+EUxYlZGccjB2sLqmkWwUUEk8WnBrwyrcYSnRcUZKqyRx1rpqhyfepgOjH6WKGorGf9m32
	7xxLSGEcQxuvnUweVByqbLHhq6AsCgzpm69rDq43w+JVNTn+o5t2fiXQp6RBy4RTqLb4=
X-Received: by 2002:a05:6512:108d:b0:5c1:4a5d:6ae1 with SMTP id 2adb3069b0e04-5c5a3d020e3mr7474425e87.14.1798832820369;
        Fri, 01 Jan 2027 11:47:00 -0800 (PST)
Received: from laptop.tail250202.ts.net ([2a03:ec00:b98a:f004:775e:56ca:ded0:5997])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c7785fcf61sm634446e87.56.2027.01.01.11.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:46:58 -0800 (PST)
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com,
	jasowangio@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mst@redhat.com,
	eperezma@redhat.com,
	horms@kernel.org,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [RFC PATCH net-next 4/8] tun: add XSK descriptor consumption and completion
Date: Fri,  1 Jan 2027 21:45:34 +0200
Message-ID: <20270101194538.934666-5-janislacis06@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101194538.934666-1-janislacis06@gmail.com>
References: <20270101194538.934666-1-janislacis06@gmail.com>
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

Introduce tun_xsk_pool struct and xdp_desc processing functions.
tun_xsk_pool contains the pointer to xsk_buff_pool and necessary data
to manage its state.

tun_xsk_process_desc() takes data from XSK pool, copies it to reader's
iterator and marks it completed in tun_xsk_pool. tun_ptr_free() marks the
descriptor completed without processing it further - data in this
descriptor is dropped. Only when the whole batch is completed are the
descriptors marked finished via tun_xsk_finish_batch().

Optimization in tun_put_user_xdp() removes a redundant check in
copy_to_iter by using _copy_to_iter() as xsk core has already done the
necessary checks.

Signed-off-by: Janis Edvarts Lacis <janislacis06@gmail.com>
---

I measured the same benchmark as in the cover letter when both paths used
copy_to_iter(), the results were substancialy worse:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.82 | 1.96 | +139% | 0.79 | 1.87 | +138% | 0.76 | 1.83 | +139% |
|     8 | 1.98 | 1.94 |   -2% | 1.88 | 1.85 |   -2% | 1.79 | 1.81 |   +1% |
|    16 | 2.09 | 1.85 |  -11% | 2.06 | 1.88 |   -9% | 1.92 | 1.83 |   -5% |
|    32 | 2.24 | 1.90 |  -15% | 2.14 | 1.87 |  -13% | 2.02 | 1.84 |   -9% |
|    64 | 2.17 | 1.75 |  -19% | 2.14 | 1.87 |  -12% | 2.01 | 1.83 |   -9% |
|   128 | 2.17 | 1.79 |  -17% | 2.15 | 1.86 |  -13% | 2.01 | 1.83 |   -9% |
|   256 | 2.18 | 1.86 |  -14% | 2.15 | 1.87 |  -13% | 2.01 | 1.81 |  -10% |
+-------+------+------+-------+------+------+-------+------+------+-------+

For experimental purposes, I made copy path use _copy_to_iter() instead,
the results were like this:
+-------+------+------+-------+------+------+-------+------+------+-------+
|       |         64 B        |        512 B        |        1024 B       |
+-------+------+------+-------+------+------+-------+------+------+-------+
| batch | copy |  zc  | delta | copy |  zc  | delta | copy |  zc  | delta |
+-------+------+------+-------+------+------+-------+------+------+-------+
|     1 | 0.83 | 3.05 | +268% | 0.79 | 2.95 | +272% | 0.77 | 2.85 | +272% |
|     8 | 2.11 | 3.04 |  +44% | 1.92 | 2.98 |  +55% | 1.77 | 2.89 |  +63% |
|    16 | 2.10 | 3.01 |  +44% | 2.07 | 2.98 |  +44% | 1.92 | 2.85 |  +49% |
|    32 | 2.21 | 2.96 |  +34% | 2.12 | 2.96 |  +40% | 2.01 | 2.85 |  +42% |
|    64 | 2.26 | 2.98 |  +32% | 2.13 | 2.94 |  +38% | 2.00 | 2.84 |  +42% |
|   128 | 2.25 | 2.98 |  +32% | 2.13 | 2.96 |  +39% | 2.01 | 2.84 |  +41% |
|   256 | 2.29 | 2.99 |  +30% | 2.12 | 2.96 |  +40% | 2.00 | 2.84 |  +42% |
+-------+------+------+-------+------+------+-------+------+------+-------+

Therefore, the _copy_to_iter() is needed here for performance benefit to
be reasonable on zerocopy path. At the same time, the performance
benefit is not only from the _copy_to_iter() change as can be seen in
the second table.
---
 drivers/net/tun.c | 88 +++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 3 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 304adb21c6ca..661ad2341530 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -64,6 +64,7 @@
 #include <net/rtnetlink.h>
 #include <net/sock.h>
 #include <net/xdp.h>
+#include <net/xdp_sock_drv.h>
 #include <net/ip_tunnels.h>
 #include <linux/seq_file.h>
 #include <linux/uio.h>
@@ -118,6 +119,16 @@ struct tap_filter {
 
 #define TUN_FLOW_EXPIRE (3 * HZ)
 
+struct tun_xsk_pool {
+	struct xsk_buff_pool *pool;
+	spinlock_t lock; /* Protects XSK pool state (this struct's members). */
+	bool tearing_down;
+	u32 nb_descs;
+	atomic_t descs_rem;
+	u32 readers;
+	struct completion cpy_done;
+};
+
 /* A tun_file connects an open character device to a tuntap netdevice. It
  * also contains all socket related structures (except sock_fprog and tap_filter)
  * to serve as one transmit queue for tuntap device. The sock_fprog and
@@ -151,6 +162,7 @@ struct tun_file {
 	/* Protected by tx_ring.consumer_lock */
 	int cons_cnt;
 	struct xdp_rxq_info xdp_rxq;
+	struct tun_xsk_pool xsk_pool;
 };
 
 struct tun_page {
@@ -564,6 +576,23 @@ static struct tun_struct *tun_enable_queue(struct tun_file *tfile)
 	return tun;
 }
 
+static void tun_xsk_finish_batch(struct tun_file *tfile)
+{
+	struct xsk_buff_pool *pool = tfile->xsk_pool.pool;
+
+	xsk_tx_completed(pool, tfile->xsk_pool.nb_descs);
+	if (xsk_uses_need_wakeup(pool))
+		xsk_set_tx_need_wakeup(pool);
+
+	tfile->xsk_pool.nb_descs = 0;
+}
+
+static void tun_xsk_complete_n_descs(struct tun_file *tfile, u32 n)
+{
+	if (atomic_sub_and_test(n, &tfile->xsk_pool.descs_rem))
+		tun_xsk_finish_batch(tfile);
+}
+
 void tun_ptr_free(void *ptr)
 {
 	if (!ptr)
@@ -572,6 +601,11 @@ void tun_ptr_free(void *ptr)
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
 		xdp_return_frame(xdpf);
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *desc = tun_ptr_to_xdp_desc(ptr);
+		struct tun_file *tfile = desc->tfile;
+
+		tun_xsk_complete_n_descs(tfile, 1);
 	} else {
 		__skb_array_destroy_skb(ptr);
 	}
@@ -2169,7 +2203,7 @@ static ssize_t tun_chr_write_iter(struct kiocb *iocb, struct iov_iter *from)
 static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 				struct tun_file *tfile,
 				void *data, size_t size,
-				struct iov_iter *iter)
+				struct iov_iter *iter, bool umem)
 {
 	int vnet_hdr_sz = 0;
 	ssize_t ret;
@@ -2183,7 +2217,16 @@ static ssize_t tun_put_user_xdp(struct tun_struct *tun,
 			return ret;
 	}
 
-	ret = copy_to_iter(data, size, iter) + vnet_hdr_sz;
+	/*
+	 * The xsk core has already checked that the descriptor lies within
+	 * the umem. The umem is vmapped therefore copy_to_iter() does an
+	 * unnecessary and expensive vmap area lookup for each packet
+	 */
+	if (umem)
+		ret = _copy_to_iter(data, size, iter);
+	else
+		ret = copy_to_iter(data, size, iter);
+	ret += vnet_hdr_sz;
 
 	preempt_disable();
 	dev_sw_netstats_tx_add(tun->dev, 1, ret);
@@ -2366,6 +2409,39 @@ static void *tun_ring_recv(struct tun_struct *tun, struct tun_file *tfile,
 	return ptr;
 }
 
+static ssize_t tun_xsk_process_desc(struct tun_struct *tun, struct tun_file *tfile,
+				    struct iov_iter *to, struct xdp_desc *desc)
+{
+	struct xsk_buff_pool *pool;
+	int ret = -EAGAIN;
+	void *data;
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	if (tfile->xsk_pool.tearing_down)
+		goto unlock;
+
+	pool = tfile->xsk_pool.pool;
+	if (!pool)
+		goto unlock;
+
+	tfile->xsk_pool.readers++;
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+
+	data = xsk_buff_raw_get_data(pool, desc->addr);
+	ret = tun_put_user_xdp(tun, tfile, data, desc->len, to, true);
+
+	spin_lock_bh(&tfile->xsk_pool.lock);
+	tfile->xsk_pool.readers--;
+	if (!tfile->xsk_pool.readers && tfile->xsk_pool.tearing_down)
+		complete(&tfile->xsk_pool.cpy_done);
+
+	tun_xsk_complete_n_descs(tfile, 1);
+
+unlock:
+	spin_unlock_bh(&tfile->xsk_pool.lock);
+	return ret;
+}
+
 static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 			   struct iov_iter *to,
 			   int noblock, void *ptr)
@@ -2388,8 +2464,12 @@ static ssize_t tun_do_read(struct tun_struct *tun, struct tun_file *tfile,
 	if (tun_is_xdp_frame(ptr)) {
 		struct xdp_frame *xdpf = tun_ptr_to_xdp(ptr);
 
-		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to);
+		ret = tun_put_user_xdp(tun, tfile, xdpf->data, xdpf->len, to, false);
 		xdp_return_frame(xdpf);
+	} else if (tun_is_xdp_desc(ptr)) {
+		struct tun_xdp_desc *entry = tun_ptr_to_xdp_desc(ptr);
+
+		ret = tun_xsk_process_desc(tun, tfile, to, &entry->desc);
 	} else {
 		struct sk_buff *skb = ptr;
 
@@ -3661,6 +3741,8 @@ static int tun_chr_open(struct inode *inode, struct file * file)
 		return -ENOMEM;
 	}
 
+	spin_lock_init(&tfile->xsk_pool.lock);
+	init_completion(&tfile->xsk_pool.cpy_done);
 	mutex_init(&tfile->napi_mutex);
 	RCU_INIT_POINTER(tfile->tun, NULL);
 	tfile->flags = 0;
-- 
2.43.0

