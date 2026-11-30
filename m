Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065882;
	b=2lofrF4OrOv8zcpAaKYKb83eJkvOxDsjKspXL+/1cpeg89dA9wdcSfPXsVW5kXksJy0o
	 DG1oJd7TyjupKY8vp8HyFli1Oys0NfMLNqpeCyGWB3O5jM4rajBdnPg7SH2QTtE2s8CR1
	 a5xiuTbPlwMaC6yabjZp3Rxc47CazH09ZJWbYZfKRWgm9h1NOJFs8pJw9KOAMF8gY/YNN
	 8hu9KHKcz8z96x6MHt+NoVseRR6yvBTkGNRo/DWHc7gyRHeoB1n+sdfuU4F307EC3vmqK
	 +AcMZPsmbzAxTQkBI5tnjCfaNKrMnhILjZ4qoPXwp58mCUIAGIFDzncU4yWGaphnWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ps1EWGXrIQHrOk7F5w1/XFH0AHhiFoL9kHXIgOCA92w=;
	b=iX3N/wcJCCHlvCUAaQFSz5+pCjXqk9e/tzyf4BhQf4DSfijSJsM3zODvelCbYIqPzRhT
	 UeK6r8GexhYEGf+UqvnCIGsAYSGM+/zzvuXHGdVueo3jln00IAc9Y4RSvxt54Kf2TjKi1
	 iITM1tIQg0YuM3Om3yPfxBiv1SYzhfrR6o/8wtn8l9ukF/tGY5Aw88RZDWq31eECwkw0o
	 dud46O055hbWmtQEj6Q4+Y8D3uk7feCniUobmCDedzymDnEXItIiSZ7hrlZF5rMtPAoT/
	 xyfs7/pX52fhHC+kk9kexan6qOhMiuhBwa7B+xVOa4b6Kfw3OtWUOpIh0XNiaqoSOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OGIE0mn8;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8F4606A339
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8F4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OGIE0mn8
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04244c3d0so84272225ad.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 11:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796065881; x=1796670681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ps1EWGXrIQHrOk7F5w1/XFH0AHhiFoL9kHXIgOCA92w=;
        b=OGIE0mn8bxI4yqTfns4pzSk37LsC16LALGYxvZMwvb/UkGFEJOTXyM41RQ32oH281F
         dFae6D/8lvbn2gJPtvu72bJuj8LFu3LHQCHyvobtktxRhfhEndfKRzwpFCHes1ukit26
         tnWz336oXPCvE2k4mhXE9hF4z2qZai1g9uSPBgKjwZZ2Qp8oaANzEky14xQJx/oUM3hM
         jADjHi3OWDs0GEUBd+fTTSK7bNWgMR5n2WG8F8bcUKrratI2A428SXP1VU02jDjTUCdV
         ey7a2/gqm0hZcfI+kk/zuccf1Pb7bSas910+4Dr8Ol5RyPa6xsZUgK4Gh+SWPLcfZGzg
         AfQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065881; x=1796670681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ps1EWGXrIQHrOk7F5w1/XFH0AHhiFoL9kHXIgOCA92w=;
        b=u9igBG/IUxe+C7m5SCkKKZOC71Lq3cn9cQaI9tKRfTh0e56nTEdYYBLo7Gvt6OzhkZ
         biasqDXgvaJwfAFx4EApCNkJTc3gEyGJVK+liGZh8D+rR3fofLEYYosgDPnzrkcrmAHn
         LfDqz2v5odg4eEon4/8m7ZfeW5C9xbwxvQqatE1w6viTKnlUQ8y6TB/RfBQGcZ+UOMWT
         hN1owvPKvY5jn77h8CFwaS/jT6K39E6teX2aqrSHaVk9K8iW/W0j5HHHBg+Ll/DK0qk6
         sa3uFAz64zVuwkcg1YP5nYyQHJczZNQzITKE7vjekYBBb5jHadHNcQnR7txjpAcsNM8D
         MUOw==
X-Gm-Message-State: APuU4Z83BVVG57dBYKHzAJvxeUPuF59UeO1NtcbdAcn4+in8LE8l70yo
	NvYl3JqVF0eh/9l2011o8ORau70UafoYP2rRJZHdTXFah4po2XirLfmMRMj9KWdsVwkp6eWiIMj
	Usgn5lb4=
X-Gm-Gg: AZFdTZdvCGKma3z9/VRvgm/394TasAdlJZGPzD9gdZ5W7nLhVOJMQac8aDIs7YontFh
	T3GByNyxT3v+kUlMBR1ueGG33uINKRdDapTg85S1FB/duhEFjQLPdCUPCc/ajl0mSx74FHAiFLh
	AiD7g555vqqK0nMDTkuG+iSvYVe5nkKF7ABkz45GmKU4Hke4Of7Gi6hhlTYKQaw4bx00nQrcscI
	4gqGFNyPq/WJHiR3c9KS1tHSAMB367Caw+pexLRxxGkvz+osSB2DncWMoK0nsWXHSSFgvl16uUh
	neANvPDuadbMvr32FFaIat4xeEKy3/BLbTE1uFqvUBThYudYQ2K3S+JSYmaPjaqHqfRf5knSwPU
	2Kp+oJWfzHl/nl+L5ek7OfAOBk64zgxCmY0o/jS+7UBJkqGNVb/ysD++9sbDL1m8yRkY6xFmljH
	ChxBzXL9tbJ/2bi0A47v05XpMnILLO323rcz/p3EwKzolzm6SN7Ygw/fMWLyU9aws+eDOGk7TXN
	9EnF4nIoq77x6Qfx+g4oBd7BcTaXpjNmmBmBKuZ/2805O3iTaFNwuk3dwv/uiV2NBg1Nh3pKD9g
	eCkpwbbPQf9yEBC/2riesCywP6BDydDlW1lXWI+zoc0rw72SbOfjbhY/30KGjVOroxBBONP1vge
	X0B17jozgy+aXcpU=
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr35373192a91.26.1796065881531;
        Mon, 30 Nov 2026 11:11:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm55591195a91.3.2026.11.30.11.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:11:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 09/10] ss: fix shadowed variable warnings
Date: Mon, 30 Nov 2026 10:47:10 -0800
Message-ID: <20261130184752.545119-10-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130184752.545119-1-stephen@networkplumber.org>
References: <20261130184752.545119-1-stephen@networkplumber.org>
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

Rename variables to avoid shadowing.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ss/inet.c | 11 +++++------
 ss/tcp.c  |  6 +++---
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/ss/inet.c b/ss/inet.c
index 53720983..d916e23b 100644
--- a/ss/inet.c
+++ b/ss/inet.c
@@ -478,14 +478,13 @@ static int tcp_show_netlink_file(struct filter *f)
 		err = -1;
 
 		if (h->nlmsg_type == NLMSG_ERROR) {
-			struct nlmsgerr *err = (struct nlmsgerr *)NLMSG_DATA(h);
+			const struct nlmsgerr *emsg = NLMSG_DATA(h);
 
-			if (h->nlmsg_len < NLMSG_LENGTH(sizeof(struct nlmsgerr))) {
+			if (h->nlmsg_len < NLMSG_LENGTH(sizeof(struct nlmsgerr)))
 				fprintf(stderr, "ERROR truncated\n");
-			} else {
-				errno = -err->error;
-				perror("TCPDIAG answered");
-			}
+			else
+				fprintf(stderr, "TCPDIAG answered: %s\n",
+					strerror(-emsg->error));
 			break;
 		}
 
diff --git a/ss/tcp.c b/ss/tcp.c
index 36e8cb3a..5809f9fb 100644
--- a/ss/tcp.c
+++ b/ss/tcp.c
@@ -451,12 +451,12 @@ void tcp_show_info(const struct nlmsghdr *nlh, struct inet_diag_msg *r,
 
 		if (tb[INET_DIAG_BBRINFO]) {
 			const void *bbr_info = RTA_DATA(tb[INET_DIAG_BBRINFO]);
-			int len = min(RTA_PAYLOAD(tb[INET_DIAG_BBRINFO]),
-				      sizeof(*s.bbr_info));
+			int bbr_len = min(RTA_PAYLOAD(tb[INET_DIAG_BBRINFO]),
+					  sizeof(*s.bbr_info));
 
 			s.bbr_info = calloc(1, sizeof(*s.bbr_info));
 			if (s.bbr_info && bbr_info)
-				memcpy(s.bbr_info, bbr_info, len);
+				memcpy(s.bbr_info, bbr_info, bbr_len);
 		}
 
 		if (rtt > 0 && info->tcpi_snd_mss && info->tcpi_snd_cwnd) {
-- 
2.53.0

