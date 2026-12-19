Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655708;
	b=nPtnYUgH2ibyo9xMDuqEGpvc2Rpam0ntmBYQsCUXP2r5EfDxJjzAw4Mub4TaZeLD/lPy
	 Zp8R5o11c2lAep+rhzOd8xU7nc781A1QJiEH5CS3KSa1wC6gTGqFXn96OkF+NjlvZ0Lu0
	 XNcdWVWqNbrCs7gnDze02T7ebm3aLM4aaC7w9yri+CVB2rfWhh3Ovvt94YKiMtlfhRJnv
	 TUrMAD+k0ciu3kJ/DiOvJ8//Dh9fbDtQJKo5fJ34sKTzvG2KeaI0360coj0uRPRnW2OXK
	 7iRqRJ70DDFd8MmNdygWDGK7gxGGe0S7GRx172rnAtMcFt2v2XccWf+YpVnS00OZDOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
	b=FD4dFimYHhsBD+W8P761p56m1KDSQfk8C0RseCJaLYQ7aVXKHiHv5F3nsxaiuEFyPGzx
	 u2HFKjOv/NSHUo8TDL578UGew6b6BzyKbRSmn+0UFAlTyFN7HEix/deNFNHO0qaoZPi2m
	 Tifv3Hdguyt/r3bTny+OeUnONHpyJCEQpf3sw5vbmZ8ufDJ9HL15FVn9PqoodMhyEAWI2
	 /RKH1J0w/rXbZ5Fa/Ptqyk9tA4l/ZgltrUqA6vjGdWBNtF/dJnI3MHogm2wbT9YDqREHP
	 tTb5lOfs3ZWPBGTvy+/8Pbn2pxU4X2pL7igxVyGmzT5LTLWK0oTIntR6lsTBCrr+sww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcUFDecy;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED9C606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 04:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED9C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcUFDecy
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so792441a91.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655707; x=1798260507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=CcUFDecyqgDSsgBxD54jbp6mznRfS23ro1EDhv7Hx/ST1wb4zMzLmY68sf61I5qQ90
         39c98sSYFq20wYTZj/NmE16D1kpMzfdW0VCGO1o14vKRKuKeXfFyeAznE+MhnUJaadax
         XqDJZ2XXKf87OVwE33ME7ZhjG3JN6GmRYKG2IZI5JKkoqJ09pcH9SqPspV3VcL52JqQV
         vvPR4EH5bUH7a7vrTWgWQqBMnqRbQIGmn88kK9i52RWqqA7XVCSicxhYTFLJOFfiGAeH
         vsHh6wSH8DeWyS2OX420+TOOK15SPS+wNRwYiyjHG4taUcbxJ+cwQv4o1ZG4tKsD2+X2
         pGKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655708; x=1798260508;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6VzSsmUG+ufffRK4L5tcyrts9xnW8JGCj14V5d8IGI=;
        b=YT5tJfDGnG9GFVCx4Nj69qC4vla8jE5OVqfFnjHzBAXHMXDqzsrsb8cLmq+fILvZU1
         PDmGaIZz62+i3Hna2AWpKogjGXu4KtDL5AsgKwYR9+Bm79TyGPk2Vkfr3rO6/W4/OY7U
         +XEEUgslfCtswRSo8FK6HX9dWUa1gNVTrXIEm5v4NZAa0mXGCNVzekjhdzUDr/0lIzqW
         87IbPXf+Tb59GucK64CR0Qo/arG65Yf9+125Quv0xe5HNqo6LRweNTqZJho79XouoOy+
         VnbTKLQsvfsLbfIanPwnzxhf+F6YN0En/WPDvGWg858RyXzEpoBBMDZC1ndpCc9+T8be
         8V5g==
X-Forwarded-Encrypted: i=1; AL+hErFh7eOLNJ+AQ2WAl7iXI4xMFI/q/nao2fXNyGDcvgkKmPGcAOAVbVaEYRPaQX8m+0deVvzFnP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFibF/arQAJC+s2RCl9B7eMhR6Qe7ebKyC6XoJVVOvI4ehmaude
	gTMNfzZGXvIrnZHzS9JqSYm8Rz6cMNEtQUk7GL2sHdOMsgOntdG3TU8P
X-Gm-Gg: AZFdTZdYwaGQG/ErtlhLLx+SyFcY8NvTDTDJUQ9UnpaHwrCAFJt7SybdihcJIKRbr7D
	KWV0Geu1o7I5yvGmOeRcpcUWYMP8sORVwa4lpQQL+k5rsCF5jza3qMGRdwwphWNzjotB5FHnQQf
	MERR5M7FgVsUl1eDWa1CYWafI7Y7NspMJksWWWkc6FBfNt9L1p8cius8cUIa50R1a3N9LJLs2bI
	fK7O4ApTUiM10g98EQCVU98tT8LVYLk+/dY12UJigiZ2KjQj4YfLe2VV6MdHNLKppgIZMtuVTt8
	hkxBcGueBgvCYEpxv1oNVllNKbKkwxiOW+spnGSAbi4e/mGJK/HFXtEktQf+2z3DpIWJHueJjgx
	892c52rD0145dcn2G3s9/oh80XPtfqpqXoqEooGUiuoDAV+3s2uc44e2EQrqBFX2Y342oRhvRxO
	06coiMGaHqXQROCjQiqt7QjWZyhESEUMbIoI7WECN8Ancbd8vaF+MdbK01htVAt910M7si35JK5
	BmbqEqeDey2a2rsJSkQHUw9eS2c6OKGchLYJfcc/NpHODKDCgW2EwuGOFjl7zq6K3+pJRxztbA3
	PW455PHInS7JtXqSX6jKqEwH+nnarmol0/hwOKD6JoJKozG4l7F+n7FoQFo=
X-Received: by 2002:a05:6a21:ed12:b0:424:9fc7:c5bb with SMTP id adf61e73a8af0-42cb7979428mr612842637.69.1797655707549;
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm485658a12.15.2026.12.18.20.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:48:27 -0800 (PST)
From: l1za0.sec@gmail.com
To: cel@kernel.org,
	jlayton@kernel.org,
	trondmy@kernel.org,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	horms@kernel.org,
	yebin10@huawei.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Sat, 19 Dec 2026 12:48:18 +0800
Message-Id: <20261219044818.3929348-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

When CONFIG_SYSCTL is disabled, register_sysctl() returns NULL even
though no registration was attempted. Treating this as an allocation
failure prevents the RPC/RDMA module from loading.

Only treat NULL as an error when sysctl is enabled. Always destroy the
counters at cleanup, including when there is no sysctl table.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: ce89e742a4c1 ("svcrdma: fix miss destroy percpu_counter in svc_rdma_proc_init()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sunrpc/xprtrdma/svc_rdma.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/xprtrdma/svc_rdma.c b/net/sunrpc/xprtrdma/svc_rdma.c
index f67f061..bfa6741 100644
--- a/net/sunrpc/xprtrdma/svc_rdma.c
+++ b/net/sunrpc/xprtrdma/svc_rdma.c
@@ -213,9 +213,8 @@ static struct ctl_table svcrdma_parm_table[] = {
 
 static void svc_rdma_proc_cleanup(void)
 {
-	if (!svcrdma_table_header)
-		return;
-	unregister_sysctl_table(svcrdma_table_header);
+	if (svcrdma_table_header)
+		unregister_sysctl_table(svcrdma_table_header);
 	svcrdma_table_header = NULL;
 
 	percpu_counter_destroy(&svcrdma_stat_write);
@@ -246,7 +245,7 @@ static int svc_rdma_proc_init(void)
 
 	svcrdma_table_header = register_sysctl("sunrpc/svc_rdma",
 					       svcrdma_parm_table);
-	if (!svcrdma_table_header)
+	if (IS_ENABLED(CONFIG_SYSCTL) && !svcrdma_table_header)
 		goto err_write;
 
 	return 0;
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
