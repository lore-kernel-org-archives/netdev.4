Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813118;
	b=deuiWcXeC7opPYBNjmon3MPYKy8MlVFgNDkzIfV41whtETtOEdRRKMI0aVBcbUs5qGet
	 i9nq5C0TfamH7uT+5XuV7VzWwY+wojYMdL1ZYnGaiB5EFSuKATFpLHxvkhEol8hO79NaR
	 zvYcLttlZJ7VhK17krPsHcIzM6PRppaO9XpgAND9jtyH1m4qYZAJ9rtsBiuZYlVZy8tzo
	 uvw1Uf0ZIuQxiuZb4LcK3iuBoDo5HV24qeyYsZMjedRIgJSrSudw2DWpP5neGAPTKAj/+
	 Krs+MgqB4e5dyK7+XyQbC2tyOovCl4FOvjnQidd++nJlR/+5KtVtIJTM0Y5S294cUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
	b=CDup6uTcUgOrqSNiBn/Jf2jD34C/IaOnn6RmTU0Hp2pB/Xfp4aLHcK/dgbrrzOELKZZD
	 8SS2IuMPwg7OhU0Yo0Km6QZk5Fd8wnQU8tF2ZEz9cCXH25MOw8efgvhrhpxvW9w+oArcy
	 cPqmjqY4zu49FJBKEKUA8YxJGh+XTWgRdzE/pICIygY6SdjssPPxcTiQsGXKubtebD+RE
	 tL+4hAamTP3+Nn+o9SSEkJ2Evf7vj3jHumFk5etIiNo5XskVn758ubsWQ8VH3Go5T9w+A
	 G9EbCYKDSDU4ka7SQJrOBNMB0iVdZQ/Nip/lkpK2JR79Hxs0jd7a89EafM5Af1Ah66g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlpeX88G;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4CC606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlpeX88G
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso59414625ad.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813117; x=1799417917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=vlpeX88GYEoPitW7tF+mMmlEz/qGZ///SJArcKEWvLHojY1/vyT4zkbqov5yAsTiGt
         taFpcGzbF6O4B+aXWGkXP9XrMxsVwYzSoRsvv8C9HjNsl2H2AQugYn/+2ufC1mI153BR
         3hGcbYMfRHbraaETWIhcEDf4UseuXI7Khp+EKFm5bWXoDwOCVjHDztv34UR+LEKv7AD4
         B9RpT+hJVcD4UI6Raf9+DuLAcGeWcG9gDXdxCbW4rzLQi2pLr0V0rSDUqooi1LZv1o3S
         VcILARGaNW4OAiQRMjmkhqaNORhDQOry0SVVoyidbrSjaerRz0HUGrJLFyRcuQvfPFrl
         oJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813117; x=1799417917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hpn6PzGxBizxg8uDhDB1XmRwVeNDaqFJzXNq0NYoEpg=;
        b=qRVINPQlxRgYEDJKtwgSzenEeYCVZUtFGeJn0P4K09tUVtFx6Ojfl8AOvaZTq2mFqE
         gd9XTdtQ2VeMKSzNcrRR1HNkUnBvybtw7O7zrd3c9Jf9LTPlp1moXqAgSrsAVOy9X8dG
         KkzPvc3Jn/3dyVVMksKNOdyQqkoGqifexjDDMOdg5i8jO3x1WkRyhHwqjur6JZVcO0ed
         CwN3FBNlZlxDFZ26Z2x0IVZnJEtAC3pz1o/J4YlOcCfDaWzJuMUSmcbfd5E2hYmzu9yc
         kKycwBbC8aBs1GOLy/UKZ980FUgQaUqMWk7GEBOSBS8kWULhSCx2zi7jqPVNu965pFvz
         KMnw==
X-Forwarded-Encrypted: i=1; AL+hErFv0bQHRFZgbuB5K3+H++taRhxTUDtjtuM3TNa2EIVRPb+Ycvz2gimLav4SYGL4CP+Nq3plmLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuTsn1qgq/dyh2p8f0oFlEkWbnGamff30PtPgw90h/Ous9kfd0
	dPDk7/KQ0oCPd6WdyGd0G1FTjsIiG9n0NLX7fJRTAdjhVJGe/CtOlNfC
X-Gm-Gg: AZFdTZer01JAGxryb+V3dMLFrYxlwFV8pGuNYXbhHgTb+GLFfQ7KzSCskED3KS/CM+3
	ifQUs5tTleKsBxk4eA2XAABGg4umo9KQaAEV+m0PGoovBSmj7XiqwZCxccJAyybxh7E8jyKbfmH
	//PQB/CpuOKk6FgH9T3DBI3V8Po7IJvM10x/kA7i1vKHfXaDykfeDpfFj8f7dFlbMizcycUbDSi
	g/aeyRLZvOtwXHibu7Lnhk0Db7tz5SXmYxVxCpY1LhiaUxH7QbYho5A8UB07HwMpKI9KMdi9jEB
	AnR+7OaSKqI9SnLm0HHPdFiT81+HQSYFXJE0O9LJId9HLt6MUXA9HEceGja/KDoappubOhgl7xX
	lWtvO9q0d3JAQRglpvJ2MJtlDGOoPqGQ00bS9zUf0hJ+fI8kP8c5h0plj1lcMXr2yhAUGg/AsTX
	fboiqC4ham/D4y/qTV4WGfIBu7w/u4EQCyBeu2L3R4WvcU74GB1SqNd3PZnO0M4Us+Y2UDkhV05
	B5kj9wHc+xhH0szHT8OUKLbxpV062fgQT7hEJ6mYZrTe4WPpb+IFumPk4QC4MHju598o0mXvyP6
	UIDUAHhgilgMI6E2N9WCkbfEK+m1fCgN286rS+rdtF+yLQ==
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr271183015ad.42.1798813117481;
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] nfc: llcp: free the SDRES TLV list if the netlink message allocation fails
Date: Fri,  1 Jan 2027 21:18:25 +0700
Message-Id: <20270101141826.1960754-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101141826.1960754-1-congnt264@gmail.com>
References: <20270101141826.1960754-1-congnt264@gmail.com>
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

nfc_genl_llc_send_sdres() owns the SDRES TLV list it is given: on
success it unlinks and frees each entry, and on the nla_put_failure and
free_msg paths it calls nfc_llcp_free_sdp_tlv_list(). The nlmsg_new()
failure path returns -ENOMEM without freeing the list.

Both callers, nfc_llcp_sdreq_timeout_work() and nfc_llcp_recv_snl(),
ignore the return value and pass an on-stack list of entries they have
already unlinked, so the entries and their ->tlv buffers are leaked.

Set rc = -ENOMEM and jump to the shared error exit to free the list on
that path as well, like the other error exits of the function. Found by
code inspection and compile-tested.

Fixes: d9b8d8e19b07 ("NFC: llcp: Service Name Lookup netlink interface")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - Set rc = -ENOMEM and jump to a free_list label at the shared error
    exit instead of returning directly (David Heidelberg).

 net/nfc/netlink.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/nfc/netlink.c b/net/nfc/netlink.c
index 224bdfa2dd0d..900efd0f0ad5 100644
--- a/net/nfc/netlink.c
+++ b/net/nfc/netlink.c
@@ -371,8 +371,10 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 	int i;
 
 	msg = nlmsg_new(NLMSG_DEFAULT_SIZE, GFP_KERNEL);
-	if (!msg)
-		return -ENOMEM;
+	if (!msg) {
+		rc = -ENOMEM;
+		goto free_list;
+	}
 
 	hdr = genlmsg_put(msg, 0, 0, &nfc_genl_family, 0,
 			  NFC_EVENT_LLC_SDRES);
@@ -420,7 +422,7 @@ int nfc_genl_llc_send_sdres(struct nfc_dev *dev, struct hlist_head *sdres_list)
 nla_put_failure:
 free_msg:
 	nlmsg_free(msg);
-
+free_list:
 	nfc_llcp_free_sdp_tlv_list(sdres_list);
 
 	return rc;
-- 
2.25.1

