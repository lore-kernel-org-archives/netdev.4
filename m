Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790298;
	b=3fEPsJPTwQqTTHNpkiX+plxqD2wy1Teuv4jNWQ5Qt1/i4KGfis9xo6GC2Ic7LIezMN9l
	 Mosszph0rng9FzZJh5liJjemB250mmSX05gwZf0eGljZvH5bDwuJRccxWdOfjal5I3Ick
	 bQdg0K4SVNILnKH3XFP0VrNzG1H3RnGZF0N0zHooBvv6kHFkFot4tEA9/mT+AnLk8SU+o
	 fNsM3vanBwGEKfDxG078eVmHU9i/fgJp0Vlk5hX7SJURK3kOPpqh2N9sznjlcdSrL7uCF
	 xN714BHmwlRuWDa1SpPYfTAiZiZV3MXED21Ikx5z4sqnz2kDn6eSMdSODOLEHcvmLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DNqDi+lx3emTG9t0bQnzER7yy7y0hJSh7NtRqiD+Z1Q=;
	b=TOQwGi6bg6/Tb1aIIy9ya0sjOhTqVnEYYoPMxU6n+3JzhfFnHxvAuPNLe3B+Mq3zOvu5
	 7k9q1MsdniyOZ5SpYr2Gl2yTVTRwaZYBrqArwH9gxrgD9TVF4DNIfcDDsUYlYLpiCpaoA
	 UwqpyiAJZEARVX+EX25W2m52MIKWDa8h4hoBx0zX4RpYTQbOpXbT4hOd6tQMdVfOISNnq
	 ySNXJI/is/JnNzgBh0TUPK3zVZbzhGa4xQSS333KFqCScBfjV2ZtHo7rXRyqBoR14UAto
	 mvXBPR2497cCpi8ePa5S1FMpwZ+Eg8Re9+ecrxOB7cDVJS8Q9lN/FoWoav68jNZ07CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WukUl/6V";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93739606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93739606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--yuyanghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WukUl/6V
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1535a5474so437689a12.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796790298; x=1797395098; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DNqDi+lx3emTG9t0bQnzER7yy7y0hJSh7NtRqiD+Z1Q=;
        b=WukUl/6V/BGie4gxDp1ddXbDuW/RSCdI9efUDrO6jX3jVAv4r/7MYYBhalvMhmDbyw
         Nol7QhSo0Ukgkly35iOngGDzqay1vbV9Nw1qGiLTplS7c0dC94Pg7yU0b33EtxDBcwrn
         vhD/QnCfgiCjJWQRCMq2F6PFq6dGh1UFGHBQ5sycOE7rBBMiv/0s5JweLptttctX7t/5
         ztWIoVyKNbPeSiipRxCUXEnc8vLaLPu5ttg6vQOhoMvpWsnqtzVETGURg9OeNLQyzrKl
         IREEHS6uheysTOQU4VBdvkR/VD1wB1j3EGSuCuXh4BQiaSAiJZkowMdZ6IoxPiM9CLGq
         aCdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790298; x=1797395098;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNqDi+lx3emTG9t0bQnzER7yy7y0hJSh7NtRqiD+Z1Q=;
        b=APqO2NZyd7PanqU4+krcyLauq61QoubSIEF8KK/beWPWFw/CRKWU4DTH5TYkw5Pmw6
         qg2wdmdxk+dwpjk7UmFZLyvKgCVpe+4gxq3YHoA2n08BcyRRDUFAmKAHVTjnGAc1zm31
         /J2DY+A3H+wvo+c/g+EHPdN0wAdZyiFVtaRmNPSPuwCWuQhN36ECv/b9b3PXeq2xF8iO
         DqMcqyfKQWThtBK6qnKkQVzgfH/yIJSNktFlnpuMbQ+TLFGKkeuAg+m2ckSN3qCg0pTu
         qZZA/8Mb9YuYJmwC1/girI4LPBq4KQfz3F1eZZ8QC0D/gnlaBU+Ow12RRyPJbt3uKta/
         iwVA==
X-Forwarded-Encrypted: i=1; AL+hErH+dtWfwAWwCV4Rjw9yoYUd0qKBSHq5taORhAMoazDKMpCc43hHwffbfuzhYBXShAZZONvrwZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+te6hUL2IKSSXJ2Efbgom4mIgLSM6G1+z300JJXAEgoqT+ML4m
	Klaa2lnaENVVgacm5Arxf+fPmpfVmOfr3bqgAPPnu9cRilFHMOzrQeQLsZ0nRx4Yc3I7gTA4MYT
	ivkSego2kbf45rsnPUZfrqnutBg==
X-Received: from pgfv32-n2.prod.google.com ([2002:a05:6a02:8760:20b0:ce1:403b:b757])
 (user=yuyanghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:1f15:b0:41c:9c8a:d695 with SMTP id adf61e73a8af0-41c9c8adac6mr764962637.66.1796790297775;
 Tue, 08 Dec 2026 20:24:57 -0800 (PST)
Date: Wed,  9 Dec 2026 13:24:45 +0900
In-Reply-To: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209042446.4109467-1-yuyanghuang@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209042446.4109467-3-yuyanghuang@google.com>
Subject: [PATCH net-next v2 2/3] net: annotate in-place writes of
 netdev_hw_addr fields
From: Yuyang Huang <yuyanghuang@google.com>
To: Yuyang Huang <yuyanghuang@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Eric Dumazet <edumazet@kernel.org>, Henry Martin <bsdhenrymartin@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Nicolas Dichtel <nicolas.dichtel@6wind.com>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ha->refcount and ha->global_use are changed in place, under the
address list lock, on entries that readers can see. A later patch
reads them without that lock.

Use WRITE_ONCE() for these in-place writes. Writes to entries that are
not yet published, or to private snapshot entries, stay plain.

i40e writes ha->refcount directly in netdev_hw_addr_refcnt() without
the address list lock. That is an existing driver issue and is left
for a separate patch.

No functional change.

Signed-off-by: Yuyang Huang <yuyanghuang@google.com>
---
 net/core/dev_addr_lists.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 1c007acc4b51..992e85a3acdc 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -147,7 +147,7 @@ static int __hw_addr_add_ex(struct netdev_hw_addr_list *list,
 				if (ha->global_use)
 					return 0;
 				else
-					ha->global_use = true;
+					WRITE_ONCE(ha->global_use, true);
 			}
 			if (sync) {
 				if (ha->synced && sync_count)
@@ -155,7 +155,7 @@ static int __hw_addr_add_ex(struct netdev_hw_addr_list *list,
 				else
 					ha->synced++;
 			}
-			ha->refcount++;
+			WRITE_ONCE(ha->refcount, ha->refcount + 1);
 			return 0;
 		}
 	}
@@ -192,12 +192,13 @@ static int __hw_addr_del_entry(struct netdev_hw_addr_list *list,
 		return -ENOENT;
 
 	if (global)
-		ha->global_use = false;
+		WRITE_ONCE(ha->global_use, false);
 
 	if (sync)
 		ha->synced--;
 
-	if (--ha->refcount)
+	WRITE_ONCE(ha->refcount, ha->refcount - 1);
+	if (ha->refcount)
 		return 0;
 
 	rb_erase(&ha->node, &list->tree);
@@ -265,7 +266,7 @@ static int __hw_addr_sync_one(struct netdev_hw_addr_list *to_list,
 
 	if (!err) {
 		ha->sync_cnt++;
-		ha->refcount++;
+		WRITE_ONCE(ha->refcount, ha->refcount + 1);
 	}
 
 	return 0;
@@ -389,7 +390,7 @@ int __hw_addr_sync_dev(struct netdev_hw_addr_list *list,
 			return err;
 
 		ha->sync_cnt++;
-		ha->refcount++;
+		WRITE_ONCE(ha->refcount, ha->refcount + 1);
 	}
 
 	return 0;
@@ -433,7 +434,7 @@ int __hw_addr_ref_sync_dev(struct netdev_hw_addr_list *list,
 		if (unsync && unsync(dev, ha->addr, ref_cnt))
 			continue;
 
-		ha->refcount = (ref_cnt << 1) + 1;
+		WRITE_ONCE(ha->refcount, (ref_cnt << 1) + 1);
 		ha->sync_cnt = ref_cnt;
 		__hw_addr_del_entry(list, ha, false, false);
 	}
@@ -449,7 +450,7 @@ int __hw_addr_ref_sync_dev(struct netdev_hw_addr_list *list,
 		if (err)
 			return err;
 
-		ha->refcount = ref_cnt << 1;
+		WRITE_ONCE(ha->refcount, ref_cnt << 1);
 		ha->sync_cnt = ref_cnt;
 	}
 
@@ -486,7 +487,7 @@ void __hw_addr_ref_unsync_dev(struct netdev_hw_addr_list *list,
 		if (unsync && unsync(dev, ha->addr, ha->sync_cnt))
 			continue;
 
-		ha->refcount -= ha->sync_cnt - 1;
+		WRITE_ONCE(ha->refcount, ha->refcount - (ha->sync_cnt - 1));
 		ha->sync_cnt = 0;
 		__hw_addr_del_entry(list, ha, false, false);
 	}
@@ -662,7 +663,7 @@ void __hw_addr_list_reconcile(struct netdev_hw_addr_list *real_list,
 		}
 
 		real_ha->sync_cnt += delta;
-		real_ha->refcount += delta;
+		WRITE_ONCE(real_ha->refcount, real_ha->refcount + delta);
 		if (!real_ha->refcount) {
 			rb_erase(&real_ha->node, &real_list->tree);
 			list_del_rcu(&real_ha->list);
-- 
2.56.1.987.g2ec0ab4260-goog

