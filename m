Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753939;
	b=MMQU4xBoxomX5rGmVFTSvJLknVt8czAgiJ38sh6c36r4cPFH17cQCxyUBDGZ5LfNnGGV
	 wq/Ojuz23tqCh65xJpBcUwgu4JNXtj/xP0+H+FTh5GF+/tq5NSf/ZnypZe3ndzd/GvOfA
	 IE9OAvUxSXtsX46j5fMm1Z9+vORev9vTUaHuK/BrJzBQDqNN87IHGqaK3cQb3FqodLiIT
	 j0qEnTXw9fuCvLfjSsUx8u5HtPPHYjMKlDeaYIOiVz2hUsM5f1AJeBnvoyxVAKHeZV29T
	 8mkmZ8cCgSsIHYCs2EW80/rDrplO6EHV7kDM+phLDL+UzU8cO3UGi+vwelJthtfz9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
	b=3oEG/DfnhlbxY60DsGU3nhzqBOoSSc1qm/P6ZpWekFbLqoVMcCrTFNZbMtfnmZ6PjInc
	 tpfo6m19l9ZsBhnHQR7jjrYiCecXlYryrOkaAd75Vx7E5pYRABqgntL8D7NeB4Tuscntk
	 sPYELI0v2BhusRbHhyy72iC181s8UwqtZF+myGjyKxuoZH2wiQXu8IEmpVzZaZBELxy2r
	 Nj0/WsSsJOcajEnT86ebwu6VRGuAKc4Z/gnc3nFIhUoE/pYGZetaQBM44ajau47vt9hz+
	 5aLvn3QXixn7osdUOEZFWOEWImkqU8jXOumsDxq7npzYYS040UggTDuj/d2quclNnjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eht6gv+4;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F9C606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eht6gv+4
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so173354c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753938; x=1797358738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
        b=Eht6gv+4hjI5bJgf8V5txr/9AlyPhGGuAvCi7H/dYK73LWWoF3u71NedG6Pe/SqkpA
         cK83AfT/pj+ZpG001MwX6Zu2MPVsTolMrP5DPs2h0Bfw+lCzJEtAT2z2ETORNhx8ZsZV
         e3Y/keoE5LhoRJ81s6u0vsz5x8GwjFArqCeO2h9SRPSD/7z8QvJuXVET2Wi5aSYX/mGm
         BqR6rwVRMpYr3ftLa/YPSR3PMGt+If9hielfVEM6d1eHxUaYO9OjKc+RcW/bfKiBlOJz
         B0TwRYwDr3AzLQfXCF34Mf60VQGYSsd2wQzRD2BbTSLz1XpIeVLD6pkd0CnFkKMNFQE+
         BONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753938; x=1797358738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlpTrd4ecDh2uwNdUQ8sFIzoUj6WC2mLpy8pI24koYc=;
        b=MsGY6FxAAe1qbkoEVGh3nsoi1wo4LAkMF73aLU3b5P7jGY9LHvQsr0mOEFJCKN8YZJ
         F6cMH65UqwIRKRU4Mds6yTfR3b9XWU9tXmJsDmpmnkDma9DTak0yxPJ7gbzwyHHeL6U2
         E6ITsCwKsP2bddvU/6DNmrb7Gf4O7oxMJwGWNp1GesbRtLWxMizqWd0MYynVhFO0YNzV
         1NnKlFRYmMxBPeHfQgvbqAFJmAXF3TqEOwmh2G848XoJM9EZGonJ1mukCtTw8OhF+9FX
         S0DE6Q4GMnNhOj/6kICSm4wbY53ksxWkpA5DMkX4LV/V88wJCjCAChI3gA2Mctl6xtcW
         DpVQ==
X-Forwarded-Encrypted: i=1; AL+hErFkypMYZ4ycDicw+uxlCSXP+9OP9QPklAIBoC+RDxBVmLE9jdmX2elM+HwNKNTrIycWSuVo7+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H7VvosdQo++jfjdSci+mXF021KOShjoOFMCW/GNpxLQgKuNtK
	9Pi7i86I/cG55REQwZ87EMaCetYjDv2Q4kdvfB4zE25ljTTwXGQJGUaM
X-Gm-Gg: AZFdTZfQVGv7dSIdaNslnT/Ytr+WxWMQZ9zI8MzeS/bzIanJl/ncXPtlqqJtPGFiUia
	lhG4XqRTtoN3xP/sPvEWskpL1n1uFNdxmo/Qpc8iQyW9GRZFyzmZF/pxPcEgSVKANx4ZOsaEMqN
	/jcxT99nbRItL7wATXUzSUVpVFFDXhzYi4nCzWo+Ws0tce7J4MsH+APf2CzbY8PgVBPu+v1KB5i
	1BBdZRbsY51uJ5hpovrRQZ4GnEwMQr2z/fOaWHEhQ/H1ylm6Ub0lVVTNCdsiQenlO6YjyV5Vk21
	O+AR+7R5cyAqZr7BpFV4MUjuKk8bpoenQ71F5B+MzUWcp17l95OVXJbjCNrCi/wWOsWs27pwsIK
	KU1DBpJ9kKFvG2jXtE3aG1FprHfOqMi7r0tchxYHPYYfVP15z63UMGrY5au2LADini6UgwlGTAz
	2zsx8uF3jMYyeB6yNncr8xO8Qmvrn5rqCA8j8DqZaWGczganEvPCn5JRhEVdkvE4yt8eki8eRf7
	snRB2+DEFsd86MkmNypJj5H8C9WewXXZ1quPM53q4KuQs8paSMFjSWdov/yDyT3z9JCjNMDkhTg
	lfGTsOEBJ9RLSailOapy6gp/f7F41i1iXWg40TBq1QcHaVpFdmaN/8G7QqAJDMFHnkY=
X-Received: by 2002:a05:7022:b1cc:10b0:1b5:f556:f17e with SMTP id a92af1059eb24-1b5fe7554b3mr23778c88.1.1796753937786;
        Tue, 08 Dec 2026 10:18:57 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm171853c88.1.2026.12.08.10.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:18:57 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2 0/2] ipmr, ip6mr: Take mrt_lock when filling the output list of a new MFC entry
Date: Tue,  8 Dec 2026 10:18:47 -0800
Message-Id: <20261208181849.4155628-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ipmr_update_thresholds() and ip6mr_update_thresholds() read the VIF/MIF
table and are documented to run under mrt_lock. Both MFC add functions
take the lock for an existing entry but not for a new one. This series
takes it for a new entry too.

This is a consistency change, not a fix. The MFC paths no longer hold
RTNL, so the table can change while a new entry is filled. But an MFC
entry can already point to a deleted or reused VIF/MIF index with the
lock held, as Ido Schimmel pointed out on v1.

Found by a static analysis tool (Clang context analysis on the locking
rule in the comment); the IPv6 twin was then found by inspection.
Build-tested only.

Changes in v2:
- Target net-next instead of net. Drop the Fixes tags and Cc: stable,
  and reword the changelogs.
- Add Ido's Reviewed-by.
- v1: https://lore.kernel.org/all/20261204184841.1686426-1-praneethb2002@gmail.com/

Praneeth Balasubramanian (2):
  ipmr: Take mrt_lock when filling the output list of a new MFC entry
  ip6mr: Take mrt_lock when filling the output list of a new MFC entry

 net/ipv4/ipmr.c  | 2 ++
 net/ipv6/ip6mr.c | 2 ++
 2 files changed, 4 insertions(+)

-- 
2.25.1

