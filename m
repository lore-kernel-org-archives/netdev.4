Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999367;
	b=LL5CD67KA7ZxeceNFFrZcGgQJYZ1NgqZMLLFBIGu32N6lK0/1y73jPhNv6XHK1MWQ5Tf
	 HAuOlrPlsWrnjSBEYaljGdWBn3IUAaMNhf0fyrZaiLnUvQmB9e0yJvw7CzEM4/+A3hrqu
	 ZQre7glbFdFV1lHvJzIjtxFciSmUo3i1XrsTajUSQIRUxXhmXPCgkSxWuqMSA0ei3dDUP
	 wRdF5qZU80P5j9gut7J3EwvniF060OuU+W/KxjTdEM2CZcZIi3wp0YFldtov9fu7Ekgt9
	 an3hymJCAz9fbnB5Ttu8aGbHCBuRjk1Gxi/nmFaw0AsXePiG4G3uyl9m/jxlvMUR1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
	b=j5bDu8XbjLi5w6lVKHeHfTuU3IbZTdDeWMfL9iSLOvqULxMThhub8abWjcLsmi6mBcdf
	 wOBLKkn1wKD3HMbt2PrIOAeAv1Wp/a97A5W3Vj4CotqV7NNFpkN2DHwPZICPF2typp+PT
	 VF7mgquEncsNwGHk9JDLGdzedz4902euqmLz2x3jfMBmSHo/Ndo34e6B2wBxSMc9SQAdq
	 tv/IvnOJbmSh/GhFf8AWE/QfKsNMOP6n/J774jT6iT1KSryWsLj6gltRcpdHQq+aqS2FO
	 u3irECew3Yel9MnS7Rxa5KHFPjIlzdKymVSDzTSuAJIzWrVUegNcsFDt6jagxCNz64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGOhm+c8;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E23606A335
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E23606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGOhm+c8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386bd881d39so2181511eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999366; x=1796604166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
        b=IGOhm+c8kXi6P/hvIuutVUieqF6XxIIWfJMyr5OIJ/Vc5A0q4K+lCil2FnycbdJj8v
         x20eZZrFHC+z6YTW7o5oYUDknyyzNZWZdFxvL+iIERqauc9Bwflu3Tb0NrFMmSD8x8mX
         wGcoTl7msLqrxrU80rQMOqVR5Pcay6tqZerbrLuMVLpQeZCJlK7xhERAQOMboMySvsRZ
         Bz3AUb92hdZsP9nkF8X1/C6WyrJvkJtOt2o41eub/zLCRABmQJpu243QhvIS9SpBh2Zk
         bBhyXL576tvn1sULsxbSQnhtOYo7Z5a8tE/KsfKOj2Vrb6zFLAtb+17KBBRC0wetGn3B
         pyDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999366; x=1796604166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
        b=L8XltxHt8Lceu14o9TwBTN5t3hrbXr4Tjv6dci78hZX0f4rQE2g6UVk9tOiUxkXHrC
         Nj74s475+hWtgxDRVYD5O6T7UW5Lls/rMVvRS2v+D19Lj5qmeJhgnNary1InpVfBQXdU
         GatYH8Cb9UIGffIIv4QIYkQv4nRn1ZCuXPyjEY0wPQgKgtOTkly1EgbMHhA2xMEak1ob
         je8CWj8I7L0M9yUX3iwAAvTVVfyG69UXEWE64VWJ/dIW3USjeVBbDRfKlCyYaHAkiIho
         C6y5pqrmdgnxWqat4Ff7BXm+fCtZlQyCsvrdW8dQMZPcP6RnKtdHIXq25T5uOj/b3DbP
         jKkg==
X-Gm-Message-State: APuU4Z95JWGHfsEQn4pMMJi37+IRGIMp5pMvA4g39Zup7mJLrYAuX62Z
	5ytM+AiAEJF11ARNjPU9QEEZVmieJW4upfxJgREhIkpveOUtcbMARdbnt17r0eEs
X-Gm-Gg: AZFdTZcpbDd2EcphxVb0R6TL5bLWwLUFF8TqNKSIoczga7+IFFHIQSkn/76mtGzHVVi
	ERFFLUnETEQC+FsGX2yyK5p23TAb+wtl0txwgBsx5JFP398ZyIU0BhJ39f6KG3GnyM30uxxyjwo
	cuz3fQLYQBDwxFR/aMulxv+bdGEWFu8UuOtRqsd6WqZ5W+qvTFVlOtHX5CZAfUvxSCmMlY0AS99
	y1CwClijHYzTOaUhKmAYKRD6qWjM4TCe2OJjtOOAcYYYuYKZh9T/62L2wDd6tKxQSRmkgvXdorZ
	CTsYYL1598v7NRiR5YsaEOxvvgKFiihN5c27GVwV7TyTW541sV40axxw9dQB/xQ5zBMJEbn81W9
	2Z2RUM7DZlIJwUL5GmpqEzCcvG3I6XRG1mDszbir0jH4htfNgp23FJLYBt5Fuy6DKB4wywnIueN
	nLw4yoSlvIYM1OAElVmxRsrta7I5mBC1I7vlVB7oIx31UIXXuSfQRm/ktUi+ZKBHzLbvwqlfZby
	2+A+c1fg9rmAcCe1SZ48of57NBA0Va7jMzB9odBwm1VXD8bGZghQJOXvT3dKjaOpLXQZtc2yFAD
	KZdU3OVrGyEmKr60hCpI1kWa8vGvxO4sFO1APjY7UwLXjj7cBcse1O0LaGQZWhS9RPKVD+phWEL
	ucWYzlZgzW5acXSPuphvFGerYkQMSbm5JziTi+dJ3hxQVWA==
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr24888610eec.9.1795999365768;
        Sun, 29 Nov 2026 16:42:45 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:45 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/3] net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
Date: Sun, 29 Nov 2026 16:42:40 -0800
Message-ID: <20261130004241.4025907-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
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

Return the new filter through *arg, as the other classifiers do.
cls_cgroup_change() never sets it, so the RTM_NEWTFILTER notification
for a cgroup add or replace has handle 0 and no TCA_OPTIONS:

  # tc -echo filter add dev d0 ingress handle 7 pref 1 cgroup action ok
  added filter dev d0 ingress protocol all pref 1 cgroup chain 0

With this patch it carries handle 0x7 and the action.

Fixes: f400923735ec ("pkt_sched: Control group classifier")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/sched/cls_cgroup.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sched/cls_cgroup.c b/net/sched/cls_cgroup.c
index 28701d3916b8..521901d8538c 100644
--- a/net/sched/cls_cgroup.c
+++ b/net/sched/cls_cgroup.c
@@ -119,6 +119,7 @@ static int cls_cgroup_change(struct net *net, struct sk_buff *in_skb,
 	if (err < 0)
 		goto errout;
 
+	*arg = new;
 	rcu_assign_pointer(tp->root, new);
 	if (head) {
 		tcf_exts_get_net(&head->exts);
-- 
2.56.0

