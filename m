Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194523;
	b=U6NOre0s+J+G3dPkCmkb57Yo6VD10QpbR+XdHyDb5H4lu9z+zsFbvF33rVhseDlUXqns
	 bjC+/0U0IO7uSSMiElWuxNCmqSgXJJK5fK4V8IHY2HUG2bth+cIMRDjypJRrnj/V6ps04
	 sdvgd9Q3L5TAoQeI1dtrbkxSrN4seSWIbfqBfg6lPDm7ScZKsccs/n5lkUAIhH4uWWxkt
	 Gm0AIfYee/1kicUaJpTZJ8hNjWWSEu6cpN+rGH7PQr87p/jO13+9w8DqliIC8DTBdfPJh
	 HB7EwzVidmCg/jwaHKhDTAdXNxvOF0YQOSaQ8wm5ZgvfLx1QB3uTpgYYTC5MXN3tgMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194523;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
	b=x3ttVfeOz5nMudLrEYAyXInBqVTnJWrVoPtMUAlq2Gqs9kmT29MJz1tsaBr7i8nAGm1y
	 d3V6nfRu6rLIdF/VM6dB51ss6Mn/7xKphoIEGqJagk6mW6G25m06U/NDphqXIU9hBIOF5
	 60x1YksjIEV3DousMUOyFWxg7SFusMgpp5xlQNW4SP1ET/p4Eyw0kC4kkpj2qvlgeAlZE
	 FgsWQqh1mUkGdbYNn6biqjqS8PNIcgcRKlGOgnjzupNacDT3uHP1iJhynTfIYAe4Z6+tD
	 NbiAaRy0prGHA/qTybCX+b6h5cQlKTSVYplu+atNUwRiCckg4A5PrNG9ERLMIX6zrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LGdC7wWw;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EFC606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=LGdC7wWw
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso2178320a91.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194522; x=1798799322;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
        b=O+V1N2F9AE2TKI36LSgfMLD3ucdJgeSi9TbHU7ziX83alJzFowP3z6NB34ZiCTEVTy
         wZ3wZA9JVJHF+M/tT3ICP+brGpZOnlEmF4XeWsV4Jm4sg6ikeS7Dbpqv3dlv0r8pJ/rz
         NrkfzrJBEb5gA51n2mxrD/1LfBrZ8fYRbAaydgXyxk6nC9kRGBtlJRcakg36mOG1kb3w
         12QCea0lBtz241iaTEMrC4Bd7U/9AN2/b/ax+BglV8ksecjS6aMin7k0l6i/LUiNOY10
         jiBrVcprU4LfTUeJXbwNUN+ht5rVZkY2mvJtrZtpGBtv2/bssPTopyb8K/4b1Vgq7NEG
         66iw==
X-Gm-Message-State: AB4q+uH4pPt4rdxaqJVkTFPYeRrbkx040//4ISwzgE0YBrP8dEKedgn/
	8Dxyj+45hSOipkskoxglRUVbw+QJeSaVfNuy0Exjw79TQi2uVQfTFbt40ORqrupJibX3qYPALZ6
	lxnHwmXRDRYcgxmKS+ZmN9eSb37lVRuJ4oZOqETr281JlS0h8nZU0OSa/0v9oot1Awfw/KggcsW
	lyeoab1rsuxavbK6BxuELLgRlirbrk+GJq5Hbqe17aWtf5vHWqYCNDl+Bk92lKcx4OG1Ee85F37
	BeTqSEtSw==
X-Gm-Gg: AZFdTZc50dztaBPkKpb2V+iFsAyRgbV12QLmuhxee3RHDZjVv9QIngbxD/zYMyLVp0D
	6O5Tz6oku4dyIu4JCQiAUx5vmuX7Jl5ctzrWc5D/UH23ITH3dY8yTNZ68KNXHMx/myObvc3A0SI
	joXZ8J5MZ7RDXSpaJQWgVIpCUEh6pHWCC1fzKZzNIXC0qD7byAnolESUcxqIppe7M7qU4datSo6
	4u/H+w/CBrY9dO+NY2ZuHdjZh+yFr/OwH1FjPoZpYatuMrSXkuBcQTWhGUmKaNGp/d6bbB5eDUU
	kIQvr9INOCUOsAbgrbVIQ5nAfcCVyunrXDjUKaON2HSVd+xbHuRP/DO+tF/Pu/MceGJEcJ3nkM1
	Jo1Ecg72B0sEerE54exVVQvxuu0dAVWtn1I8Ra7DNzxGm1dIUkP9pu/e59YvVcr1Mir2ecmsMMZ
	9mAKxocGf45Bx07n/fSa44FjqghCjN07/xplsglXYXtA==
X-Received: by 2002:a17:90b:3911:b0:3bb:dc7f:deee with SMTP id 98e67ed59e1d1-3bbdc7fdf4bmr7122722a91.53.1798194522381;
        Fri, 25 Dec 2026 02:28:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b090ce67sm11130183a91.1.2026.12.25.02.28.42
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 25 Dec 2026 02:28:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4683255eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798194521; x=1798799321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7mw9pEdI11dT9KfGtqsLw/KrwpsiZy/EJK1PpPzbQU=;
        b=LGdC7wWwTP13iD7kAWaKehvpxdeAH7kkx0j9l0Fi5+cQN/e0FvDXuBxd3OVQOr8Y2E
         58gJgpwpXP48a8pytFveDIbnzmYP5aXuwiTKvHOIRr6IuIZDx7JBdpG++FA0vxUhwQiX
         cDxyVVGZ7LN7T0YkIK6f44Kzw8qMmtFtjC4GA=
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr16693217eec.30.1798194520826;
        Fri, 25 Dec 2026 02:28:40 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr16693178eec.30.1798194520193;
        Fri, 25 Dec 2026 02:28:40 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm26233793eec.1.2026.12.25.02.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:28:39 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net 0/2] bnge fixes
Date: Fri, 25 Dec 2026 15:58:28 +0530
Message-ID: <20261225102830.1689017-1-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi,
   This series fixes a few RoCE auxiliary device bugs.

Thanks,
Vikas

Dharmender Garg (1):
  bnge: detach RoCE auxiliary state before releasing it

Vikas Gupta (1):
  bnge: Set the RoCE netdev before adding the auxiliary device

 .../net/ethernet/broadcom/bnge/bnge_auxr.c    | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

-- 
2.52.0

