Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786343;
	b=3JJRia/nAl4qjejsZ4lxozdXXp3H8wP72RJpcum3K2hKyRsGbxSUJMiF+ON+6U3AfYhq
	 PqPbhbp5sARc6O3c0DmPb+3tLTTgqai79JrbC2fPSoGLWqYSCPeFr4bDNkdBeaQaQ9DQ+
	 0lR2v9lMHbW6p0ntrjvZNPH/8zs0+wB4BJ/Q7SEqghjSnzIIjN9uWJ95hLWGaPtwPmusu
	 ZbF3hyjUi+BJv+Mtf2LSYtRMXr4aGTR0K4XmG7aQ4Hs2+neU/oWI241Zi3JnHd90hWCbf
	 oYdxirQVc++O7v4gAMhe64eg8GPTTuJQjnnoCl5bDr75KtZGav4NTvkuHG7+hIcHL9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
	b=O0Td0ILC/fIALCx3xxfzdVEU+IO5lMTkH/TXYYbIIz2ilgcQ4tuCQefcIN5jg2MUcuJa
	 4hFeLSjU8BiHtpxUJeADMSzV0u4DNS0TmCOUliGua03+Ohfuk9JLCUZSPZ03bqzQ51ZEY
	 CK0u5bCk7nFUGCWQhF2TP0PbwAhkJBDU364DNXnWoO9qfmD++qp6as8F4jQ/JBCZmpMDv
	 FCQk8iMAiBfDNtp7tq4FM2QMsDsO4JsyHvKnIhAYnNeaBTeNoKz4l1+jEs3EaO1yjiArh
	 ZRmRt7UShyz/oNjDv6+CaQuxat9K0SclFXm8ZlbVyQf4ea6ltaombiftS94nFxtbSKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84565606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84565606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so3585736b3a.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786343; x=1799391143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=iY+zC8grIeosrsTn/jublQbWLhzwr6JqfoV7nZJz+3KuKU113DZeYlyZsWYsmyLywI
         190LIaavxOQ8HjpC/z26rN3zoP4oe9QknW8281BSGSh2k1xDkazagEtAxMFQAb7VR5/w
         OR8wv/YUGbz4moRhhubZVbacDfq0vGsVtSV7bwyXgkoHYGZUZIzFaiWDU/ywVHCizmBq
         ymfGMDzPdUSE9v6/lbu+9uECdll5HBxpDC9USQuq150Oomr/9CLVqdSOCIMbsL9MN3B6
         QIOHATvgW4D3iJ+4v4ygpb5vL7oANqUbVD1bxLW5scXdOe1/jDjKmK9/DsdsbE+FEOhU
         KmUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786343; x=1799391143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=teSnZL5KhpqtW+GMkLmv05NBYq/4zh9/H/SiwsIQk+VryOtI5Bm6AkHQnecwgjcBkk
         XEEmTsImS7ML1dHXzTqJvcR65H7mqQNc4EhUlj0R48S9Bwh7tJI/o1XV6JDRUeqbq0Yu
         9bRIeTn1AyJq0PcREgNhRODuatZpgSRtp8iOzrT3YylFwCq34OWovhAEM2/S8ZVKCKqA
         8tv94tDLdWuVUJFNJOs1gJHxaI5UK+f37PgocjbucPqZQCuipDXz/rPanlrQpLkNU130
         GgBsJf8vU3JRpiswVs8C2+FvfWDFcfXeORmpFvCX9LOuk9qZQ9jI8dIrenXJavPggxvQ
         OHwQ==
X-Gm-Message-State: AB4q+uGvvZdnIsGslaeX+pjrZTVwXqGKYmlb2o4jTgsU9CU9eQfxhOuM
	v5DElLRDOE+IduSqD4I1MOWM5fuUwHE7LAMDKTjTIiymz9UojTARUWf2ROYTuY0I
X-Gm-Gg: AZFdTZfmBzv3klpGp4Ws0WTo1eZqYNIlIToUJB57U6T5w63pgDTd3/r+zBluTK3YSyl
	2pwbSaTPge2MnJT0GV/TPu5q4MpmAPBWDLMiVWXQG49qNgr8sYF4sSQ06VY1yo9QW0XUCR21ntg
	Zcac8SMIM4l8r12Id1yjf8FIdNutElfRvowJ3QrwbZYu4AKy8FHtqyG2qmF58FWic43JLTLCVuS
	ZiP/caqgC7jN6ryIz0sPXZ576s2Itg3MqpmHFpbtG1l3+QNqxUTYOlZ2KGbvlgezAPeDLqNbzny
	VbshO74fJxXUoQG9SMybqNm4bke7uoecyaJazfsKTcC+Id3E2TDVOy5Trzb90KODNQ4NPEsZ70G
	LT2OcdvvNAdnfMB2YHVt1fnB4RQtPvne0DbcE2t1Pwf/HEQ8UtqhpnQoAGZoXjK3KKiQjVgR6Ux
	owkYWk5sO2v/B9EluQsLHaos1Dk/IDMFCnHKl5lU+XokoDpp8ovECYORiM0PfBpAUUkES6ghhEY
	abXUWde2j/CdCqbaqLKb87lVDl008VOPwLiTHo/ev2cDqpxHES5FK770ZMol23cDNfHoD1LXivV
	bDDROeAIGX7Qu/gskjya7upj6Y2i0LxaWe5C3LxUmTAhspi2vSDX0wRXVg==
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr226225865ad.24.1798786342726;
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
Received: from ht3t-LOQ-15IRX10.. ([103.67.51.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm28532427b3a.43.2026.12.31.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
From: Zay Yar Htet <zayy4699@gmail.com>
To: netdev@vger.kernel.org,
	alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
Date: Fri,  1 Jan 2027 13:22:11 +0630
Message-ID: <20270101065211.22132-1-zayy4699@gmail.com>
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

A peer can send a DELETE_LINK request over the SMC-R link selected for
removal. smc_llc_process_srv_delete_link() gets the receiving link from
qentry->link and independently selects the deletion target by link ID.
Both pointers can refer to the same struct smc_link.

When smcr_link_clear() drops the final reference, __smcr_link_clear()
zeros the link, including its lgr pointer. If the group still has a
connection and one usable link, the handler transitions to SINGLE and
starts local ADD_LINK recovery through the original receiving link.
smc_llc_add_link_local() then dereferences link->lgr while initializing
the LLC header, causing a NULL pointer dereference.

After clearing the target, select a usable link from the group for the
recovery request. This avoids reusing the cleared receiving link and
preserves ADD_LINK recovery over the surviving path.

An unmodified, KASAN-enabled Linux 7.3.9 target panicked during a two-VM
SMC-Rv2/RXE test when an instrumented peer sent the crafted same-link
DELETE_LINK request. With this fix, the target survived the same request,
returned to SINGLE, and retained its connection. Normal link operations
and connection teardown were also tested without KASAN reports. The
crafted request required the instrumented peer; a stock peer was not
shown to generate it.

Fixes: 4dadd151b265 ("net/smc: enqueue local LLC messages")
Cc: stable@vger.kernel.org
Signed-off-by: Zay Yar Htet <zayy4699@gmail.com>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
---
 net/smc/smc_llc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index c9ccd84..741d663 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1698,7 +1698,7 @@ void smc_llc_send_link_delete_all(struct smc_link_group *lgr, bool ord, u32 rsn)
 static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 {
 	struct smc_llc_msg_del_link *del_llc;
-	struct smc_link *lnk, *lnk_del;
+	struct smc_link *lnk, *lnk_del, *link;
 	struct smc_llc_qentry *qentry;
 	int active_links;
 	int i;
@@ -1755,8 +1755,10 @@ static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 	}
 
 	if (lgr->type == SMC_LGR_SINGLE && !list_empty(&lgr->list)) {
-		/* trigger setup of asymm alt link */
-		smc_llc_add_link_local(lnk);
+		/* trigger setup of asymm alt link over a surviving link */
+		link = smc_llc_usable_link(lgr);
+		if (link)
+			smc_llc_add_link_local(link);
 	}
 out:
 	up_write(&lgr->llc_conf_mutex);
-- 
2.43.0

