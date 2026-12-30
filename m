Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672972;
	b=UakY1pyWEksYamm4uYln3bE65p2UjDyvnmQLoH9Vi/67Q6kM6xiMYiuz8mGGIBv14B8k
	 OxjImGGn0Pk4w3O1HXOOrwFQqFuSc/ZJvf/db7Di8JGJotcGXrmafTM9stJKJYoJsITPB
	 k31zB2qdyfZkL4AlbXgHv5vcJbNEWxC5snSJZas3CpHSUKpptYajmc8/lQYckAA7EA06P
	 yeO9U5tEVO0hAOvVsEdpnbDMJNpFiMnWRB76wyheSNomPWpmWwoHhY3FNFKV6pChE2HnF
	 hkygW+ZUcZ9Nj/2vryv0HIhLVPYYbgGsuDlSJ/22thnU4EiNGHfPuYpmzpTbRi5sQOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
	b=OY1kyD2jSOVfocHlUiZRH+atmxyHMW/ciEvcxq/dZyRMDN2f8vLl4spQGII7db+Zz7SK
	 Ni2dkSvXQnM/AfvIJ4sPdFh2g6ZWmbxroPg8i8SneyM6fRH0bi1dX6Z3RlLWzyLQ5TKW2
	 HY4JQ0bOkH1rMllpvZU7sKoV3vABFtamk1BnKRyGcMofIU0ZYKBMmYqRuHXFYcoU6RowW
	 0kHxfh02qFaH8UHZweBP0zgwQmkPqbe/GwGGIVW7OGxUl0bfNPFKde1UjKdwLYFpggy0Y
	 0FAa7CG31NS6dRSvpnJlCTUG7pcGMJmiWYKkoSV2Xcs4TwLlFOKaNABUDr/R8XaoIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8RjTr39;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9244D606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9244D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8RjTr39
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56075a8ef5cso78400621cf.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672970; x=1799277770; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
        b=n8RjTr39U3sa4IxZE/A9qNdBOfGRD+uvFhPH7DqGGM5KjPGZar8le6pkYeyOHZjIoY
         8dQrVIaJ45z7X7Q8HsNJN7MCnsr0ik6dC1l6e4+X7LOYNrvsU42nrbKTPwZAtx3FIPTj
         hCfbWnQNgFJ9MN4SsmWiYa6/kd4lULI9zP1AbSYlbK5X/fBZVXSyAtHeJ+caRmKtnaI1
         +ibhWlbci7tJQ1TmqWi/Q5daW3z/1/3HczEybHOKg9syIqgzJP9yCAmxnXZCESWgzvo8
         8uve1/n1D6uo3hcfuII3lmtEEbL08fI4coQ2mJ3nCQmjlDfpEhwFzQjpw3tayWHDNEJY
         XavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672970; x=1799277770;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
        b=PC7/jH6ffNZ5qTnkeRv4XC4wgDOPi2DTA94zAfHkTtYlF9SAXeF/cP7O+pqOaEM3kn
         UONndPzZ6UxI90g9JlCuxWhMS7re77v0fZOtI6sYZCdm951MqPkuhToBAAfDsDjowf3R
         Tij30lDH4/APNpQVmZ774S1A5T1Yf+VF82IvCohI9ddNihqX6Y7I2bC9Dpo66NiRS3LP
         U+jRkn2+huetbxdMJJv6h5brx5vZ6a6xgxZtHxu8KKMxACPVmiGNhzw0LDWxi3LH9A+p
         jB0p3WpHDP+Xr99ziRrvaQbuuXjwDuXDtYrR9vchQApTfHeovGgf7w8FkAATVpeHo6Bb
         8QEQ==
X-Gm-Message-State: AB4q+uEn7dLgC+rXSMC4CRkVBH2EsIv0Xe0IF9mvLH1Aabmi7w49eKPN
	W3ELWXzT8+1MhHuSuQGVUD6AXvCXkA6pfKwjArthad0GywkJJB/1DiCM
X-Gm-Gg: AZFdTZf0oe/+Y+HHacmGQByKStE3chpHrUkQQ3Jy1dIkC4RQSUpx/Ymloi3KU0w116F
	O6YKiVOqywkcWptN7vRrI7bXw0pAJ0yVDkKY0087Np75/lyDzOfiWcpFwJcLBIboHHMQKhxK7FN
	QqQzqZj6EPya/t47M32fD/QwJGg7sQvv0bhuRaKnhywUwk3G14yS5X9hTS++5j/bEhDox1kYPQX
	NsFuKJ0B1H+HhdBcwvxarfjjtF6nkc1UnlJakl/IAFQgzMT4yLiEdl2TZy60tnhKZJx6KDflvnV
	51Ud0V/gARreHM+DLvFyh26kEK6DSxpoZkx6XpiNnS9cQi3bCmNyOAjwGoqWMxlqIq5ODRXCSkI
	O/iTXbb2HIqq7KrgpH0LBTLoK4d2Y9tK95gGI1D5IIVow28rGh06fGbJv/+8gjJmTETYtZb4j8O
	g/S4IjwLs+CGrZ10gAkJkUNBajqKC4kSvBOfTvteFfgYO1UihgVUFiOKKAwnWp8iCWKtDyV3r0I
	b85vlCdFoJq3NmCCmeFHwwbm+DYwdYONv/JHKgTP0RflFa96ZT/KO3Pi4S361vwqyaOBAA8/XSQ
	m0TF/ZibhJJ+i9Zrym0nveQRu2gKTrxAAuwYoJBQincHd4EoHhFk6g==
X-Received: by 2002:ac8:5e51:0:b0:560:4660:c40b with SMTP id d75a77b69052e-5608f4c39aemr470253171cf.31.1798672970430;
        Wed, 30 Dec 2026 15:22:50 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a48b5af2sm183150341cf.28.2026.12.30.15.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:22:49 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 17:48:52 -0500
Subject: [PATCH net] vxlan: do not write the remote checksum into a shared
 skb
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQqDQAwFryL5rlTXYrFXKbLENdYtGiVZRRDv3
 rWFfs4wvLeDknhSeCQ7CK1e/cQR8ksCrkd+UerbyGAyU+amyNJ1G5Ct0Oh0GS1PM0rwONiF3TA
 x2X+Yt13VVQXey1sLcW4W6vz2vXoCU4D6J3Vp3uTCeXJmDSqljSC7/lQxvI6ogQSO4wP1X6WNr
 gAAAA==
X-Change-ID: 20261230-vxlan_remcsum_nopartial_unclone_20261230-1df9f93a764d
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tom Herbert <therbert@google.com>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

With VXLAN_F_REMCSUM_NOPARTIAL set, vxlan_remcsum() stores the completed
inner checksum in the packet, at an offset taken from the vxlan header.
Before the store it only calls pskb_may_pull_reason(), which leaves
bytes that are already linear shared if the skb is a clone. A packet
socket on the underlay device or a second bridge port then sees the
changed bytes instead of the packet that was received.

Call skb_ensure_writable() before the store, as commit 563ac32611f0
("ila: copy skbs before input locator translation") does. Keep the pull
in front of it so that a short packet is still dropped with its own
reason, and do not copy without the nopartial flag, where nothing is
written.

Found with an AI coding assistant during a review of receive paths that
store into packet data without making the skb head private, the problem
fixed for fou in commit 89ca1693647d ("fou: unclone skb before changing
the outer header on receive"). Reproduced on an unmodified kernel.

Tested in KVM guests on x86_64 with a remcsumtx sender, a nopartial
receiver and a packet socket on the receiver's underlay device. The
socket no longer reads the completed checksum, the vxlan device still
gets it, and TCP transfers through the tunnel are intact. No net
selftest turns on remote checksum offload.

Claude Mythos 5.2 assisted with this patch.

Fixes: dfd8645ea1bd ("vxlan: Remote checksum offload")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with a reproducer follows to the maintainers only.
---
 drivers/net/vxlan/vxlan_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index cb8c8e1fcc06..b12b867a252c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1567,6 +1567,14 @@ static enum skb_drop_reason vxlan_remcsum(struct sk_buff *skb, u32 vxflags)
 	if (reason)
 		return reason;
 
+	/* In nopartial mode the checksum is stored in the packet, at an
+	 * offset the sender picks. A clone may share those bytes, header
+	 * or payload, and must not see the store.
+	 */
+	if ((vxflags & VXLAN_F_REMCSUM_NOPARTIAL) &&
+	    skb_ensure_writable(skb, offset + sizeof(u16)))
+		return SKB_DROP_REASON_NOMEM;
+
 	skb_remcsum_process(skb, (void *)(vxlan_hdr(skb) + 1), start, offset,
 			    !!(vxflags & VXLAN_F_REMCSUM_NOPARTIAL));
 	return SKB_NOT_DROPPED_YET;

---
base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
change-id: 20261230-vxlan_remcsum_nopartial_unclone_20261230-1df9f93a764d

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

