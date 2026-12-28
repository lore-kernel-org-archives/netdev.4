Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469868;
	b=MbOqzqVmXCqCoj847vTwAvNDJkz99q5w5PgOkX4TccX+cRAXqg3WLmTdB6poz1N2h2QL
	 9x8kpFLc5dhP6whpARaO5PwwJjqWa5QFIbET2RP+t2RsOhF1Rk2SCxwkwPaFI+X36JufR
	 +UtzkheF9A5ewsC3LfAn+3hAvpc3v64ARlyOdgJOXUx2VNCDED9wmkKFlg98QJ4FGlUpi
	 rkq/liibAXGQ8m6oXYdWqeq8+WY8j9V3FsyKRIBpR4LyV6mBRMEvXiUrqPQOwKR9FJBI6
	 GDdWs4JcGQo5+pCj45OXEOaD8Zb3Q4c4qX00AeSx0Yr6Fq/tv7akEkxuQBmI7fu80Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
	b=sg+f3FAOQ5bJRPrt/mwzxHO3gvUc/KQRXn/XTqIb6ji+3ng58apBmsunI/zkxKrCjiiH
	 BeXYkNgftv5fYvj7uYGn1UPaeT8q3WPqQW1x8QlEDgbvik5rlrnp9wD3Z7in3Rgtk+9/W
	 gsj9QYZh7hF0IpVIkpaRNukWqj2wFYy3frXlV383Bf/+Y4COpCuCxeHKjihHDRBlvn5Uk
	 jRiEiRVZBY/DIrz2yldrDo2bHfZYKVhKSsKOIiicfvoNzpPVIAxrGQbGcK8U3Phy9Wwmx
	 qI5s/okiE7NGAkio1r3F8IctccI7+5LEEyRAzIJiXRtrCqmkM/n/vOw8OdTXjlJ/UNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F8C606A691
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F8C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CC5Xaj6r
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f8418cf993so608285ad.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469867; x=1799074667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=CC5Xaj6rlstFJ1s6kYYBbygY714ewcM5tqT7AHeqbvcNoo2Lr+hgBZUiWXDZMtZq6S
         e4Dc2V9A+/Cf7MUSuqxX7SwyQM2+3aWAmIaGeJA1BaoVauKjphmFqFFpwfwOjLxpQRao
         E+RtRZuA3LWij7FiqqehBJ6BEdH59DnzQUVg2i5/fNEcrIbZz7M7+sa6lodRoig/2uBh
         VWLXQJge594dUQqpKXonxadt0UxqCDWKUEtMzsqWZuTcRULEKGHaOK7INESuZOb1WgbI
         v5M7q/67c5VIaLzCjQp43QP1ndAh+bm3HnS52smIqL97J5Ut7m8RzP6qMBic/v6rxB2j
         ntOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469867; x=1799074667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bo1+f2LpWwlCMh2QoSVxsr8jjS11VQfyKrs2hmBxbEk=;
        b=PwUwITfFXiZnBRqmziaSt6R/YRpRJDCVZF89Hr9IaA1jMTfV2+aSQhYjqk7Ak0Ba8x
         TTIvIQHJW4VXY2GdDlPuWQw3OfvwpbKjtvoiDK7jNJS7AuggIt+uT42N3NUB1m1f2N3c
         oKLAewgADTRoybou5I+2VaznWTDQlGVTd6T39kq0cY//P4YUiLtWZdcfTMA3WxfuTKbL
         uHI/qi4mG/lQx55qT4xaKYD4wq/b0cUqP6qkFkKw7L+mwuzO/k5VEQFvSEY1kurb/Wbf
         Fyd37hGgNT9YkCK0rxpz5s/6VfjEtnYELbiv85QjuRMbOc+JSYNs6AO1hmp7grbC42tK
         VUBw==
X-Forwarded-Encrypted: i=1; AL+hErGMrVrYbqY2ewvH2ywtrfCBzeUhJw682nKaDxjcCMFr0YsklaGzN+uVVjg5YE2EMkOuc1JgAQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMvtqCUSAhEsS4LrrhLW8YwsvJY37HuKCkHZLuCpHNrkcoYcH+
	COthznqyFMik+YmCD5z6I33zdxZv/q1dgM019wmUJhahk6tYfqT7Q08x
X-Gm-Gg: AZFdTZeBi997g/bGFHHG626ykgLhoiq4oiQH/sbf4QH+kISCz/ChHQFyWYvibcc8p+R
	YOrsqwVaqyRXFFO+NADGdypqA/6XHrB83YNnAR7oaIJM+lkxWKwT+jy0PvK+5OrmsTsuXoKD96b
	lIJA/XhEeyd/dqkBVleZkNWYawCurFkIhOu1Zv3ehy1T8bHVZrh0eLttlYw+wk//Hv9j5Sn1M6r
	fKhqvXl2jpPZ7N7eUVv8nTQcz25vUstK12ph6Xc92dhL8vUI9UrmzWfoCGmO6wNtmPhRTX3N3Zi
	xcb3SpYkuKWPRjaLpVZZmic6HU8jkhUvD0dosQ/f0hbAunBM9q4AGBkPlcIbA/jr+6A+cZYo2fT
	MA+7FIDHxmibv7aZMX3zoGlQUkTmhCY1hV054BI+mqyt9PuNdtpMGwYkUB4zd521RaiDGGOZVwS
	S7x9N38nyW0faCwBtEkZlmHRRRTwgDfuq96ilLf7X0g1OLWTHVYPQp0nH+IXlkCtefXSj69Vwk+
	ed2lEg8VC95ICPGGyY2Sk7TqaQBoKrUjvjdGtf8rfqft4lRLzRkKfXf4jpidpZxhkGvIRxn12sP
	2utcDXoU8mYs+2cOgezttkDkxu3b6ZM4QLrQBvusiZapJtwjsMtzFnV+MkrpyOyAI+tjDm/Ci/7
	SpqiDtLVyfAjE9yfZPg3p2lcVaycenfq4v6EtGcszjNQgFkt+VEmPNJ259DzO8VrefIMcgSdDsP
	FcW/+yxmgnxKZE/Qi2M6C0EcGdm3sqOXDQQZA1x3RKfI4Mx+X0B4uiLzefWJvXzOcBcL/zb0+cw
	n/+3LyT2SZFYPfBA9AUZMO00uJE9Rn+cxhNNBacn2MwMya6viEjI4Miws0n7dIj5UySEexvbTEP
	7NvMsXc7bG/qccPcEK39IsUVVw==
X-Received: by 2002:a17:902:ec8a:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f77210e768mr188862955ad.7.1798469867511;
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:47 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 2/2] net: migrate xfrm_backlog when a CPU goes offline
Date: Mon, 28 Dec 2026 09:57:37 -0500
Message-ID: <20261228145737.204161-3-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
References: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

xfrm_dev_resume() parks skbs on the per-CPU softnet_data.xfrm_backlog
when the TX queue is busy, and xfrm_dev_backlog() retries them from
the NET_TX softirq of that CPU.

dev_cpu_dead() migrates the completion queue, the output queue, the
NAPI poll list and the input queues of the dead CPU, but not
xfrm_backlog.  Skbs left there are never retried and never freed.
Now that each of them also holds a reference on its net_device, they
would additionally block unregistration of that device in
netdev_wait_allrefs_any().

Splice the dead CPU's xfrm_backlog onto the current CPU's list.
dev_cpu_dead() already raises NET_TX_SOFTIRQ, which runs
xfrm_dev_backlog().

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
Changes in v2:
- New patch.

 net/core/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index d11296224dce..fd4910ed6b54 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -13195,6 +13195,14 @@ static int dev_cpu_dead(unsigned int oldcpu)
 		oldsd->output_queue = NULL;
 		oldsd->output_queue_tailp = &oldsd->output_queue;
 	}
+#ifdef CONFIG_XFRM_OFFLOAD
+	/* Append xfrm backlog from offline CPU, xfrm_dev_backlog() will
+	 * retry these from the NET_TX softirq raised below.
+	 */
+	spin_lock(&sd->xfrm_backlog.lock);
+	skb_queue_splice_tail_init(&oldsd->xfrm_backlog, &sd->xfrm_backlog);
+	spin_unlock(&sd->xfrm_backlog.lock);
+#endif
 	/* Append NAPI poll list from offline CPU, with one exception :
 	 * process_backlog() must be called by cpu owning percpu backlog.
 	 * We properly handle process_queue & input_pkt_queue later.
-- 
2.56.1

