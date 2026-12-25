Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194749;
	b=SWXXrhYPVpTyx6J08183j88f/QBSCUNY894jXmTn9t3XMpm/6IuAZva1Sd86P0FiV669
	 kmstmJqwCVWO3e0gGxObnGYK/K/jLkgTGxHx55FfllH6ktvbcVdS/sXfgKIMWj4JHPCdk
	 e97u7EJgVo5YGyXIA4oV0ymZtEdFpUBsbeWbb4I85QQslHmU5TyrLjckxvPwx8JQRo4J0
	 AJgxWyGl/7mfI6VcytkE9UDTLRM3W15dkwIIgOLjkNuVAoBb7BD+fQGJPXdTd+7agmzDw
	 IPeboKDsYuFMnrIU6Id9o3RcM4trpbwImM85SRe7xuKni5jDlgNjBntNFyD2G4XDczg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
	b=nchDa5KJUrlqIfzUUOJUtAT5CoNZAsmXvYa+ln5ZBSoPxrKyHdPHBD9Me5pHJZYR/chQ
	 3QfF/41ZFBjf7QwjLC68KD1YrdjGgidd8334FdmwnNyXH4qHzrF4BEpyYL2QMONsmQ2GP
	 5mHCtx/cph07wqr6XMb1xKvDFkBPdA/pwO+riRJ3Pg8dEUGekP21rpK4MaA+hz5dgggvm
	 MzTtQbsfeKsbU27QxH9cZVElvIhqSVdWCNPQhFVux/CHxpqPBcWpNRo4cWm6tv+K4U0QF
	 teh9GO7N7XwzP3JU3umbySKqLQPwWKW1vcFAeR3IHQZgy66vtKeyzt+jprNdEDxwb1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+GR7w72;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C5606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+GR7w72
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so4462128eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194747; x=1798799547; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
        b=m+GR7w72vPSgVPfVTZ3he7iOadtOqYlg5O/Lkx1214nMTvbKKOOs23etFQdFOb7HN9
         a8DgwtLb06ttFglBtaiZI6pdyK/baakKfem6/3kAfB2tzaaVT2a6/M/2KPUQZ8d4tplM
         d1HhGB/rD5QsPOLBvEf7LnVlRL4UHgHqvGtrlyzCbAQpA0CeQEG77iUObrGtdr9fUYMR
         7E0QgMSDVGCXBVyGcvRIfwPO6mwrL5+lBbcunlYJGinCczTcZnoJZRy5dWVygroRxwai
         3dnamSoaHUAfk1mDXtMqzAuZi4iaSLWRSk41EOfowtrQ/hWCxbqxzP9qu958qr2QwMI6
         G2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194747; x=1798799547;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BgjbPGHD4mTZfD/5SlOPTFsgU9WGU6WpMueFiXiF4E0=;
        b=GrnEsJ+KHxLFBMjx4fppvWOAnxBN3X2JFbJr2/Bug5xCPgMD22kxJdo+hMNWfQnaY4
         +6N92HjcUbOoUS7tw8mtbnB12zfJqX600qFjclOCmc00wfgBbtY4xt2puAfjAca5r77N
         XqEyvoHPQasKTLTDfG/PcJYWv11l3H7yOkeTn5dMz8q/x1mmJsmlo3WypgxlYU1BNwaD
         VzozZh1wy5uZuhLOBtxlXqOsdjQwi3fy/cj4vJ+IyhhVF5odFAZT1Ni9tlIFbnrXFd3O
         ge7r4DMuX0GOrD6M1XAxsvNuh5S9l/DgPWAVQrndqyJxXEpqjIi+u7sNCtodbkVPedU/
         g/+A==
X-Forwarded-Encrypted: i=1; AL+hErGKnj+9jDeOqqfC8AXoCIRPox20saPlUILNp6Y6dMm3VEgNm6hXBdZUPZaWgFfqtijvN5qqi1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHkq0lQ6JDzNEWKq2vHRTLQ70BS8MBdam1frvyyXldlo/jh24l
	yHZCIqecQbqONWbcXEzAest7YWnaAuFE1qgXrJRVX4zNfD1pOqaatMc7
X-Gm-Gg: AZFdTZeS+fYHXRELtQwCOccHGNnwtz7atJpTpQjkWo7fuXB9/wpKrdkO/WMU4LXiyfS
	3aNpqgQv4AH0EzgyJ+uZXpCViMMboyo+lsQl7MlwGrwXmJOdjgHaEw1CVPJpA3z8DyqCdEUNchy
	WuCpU7TgITc5YH7FJQWMLk7tpQnCs931Ht/NNL09PqSipJwyRQOXEe2aFMjFxUePOxWqjY0TJL9
	ECpkkH+RWWUFWPFEdIy375oPHtYMzZcCCKZuuH0Xw5jBaWszhLWTmLuS+s0y2PfAXjWh1kTWyHi
	r8GtNU4sO2fjh4H63kYAPt7eoyPgFg7rJgG5Sy3Xq5YN/vP5D97K4To0+x8fJeOkbBkhaB63F5p
	3eyBHnUdmS5ZdXlWWuKugQ46Tr8iaWIWVIaBrnsS32H1h76k5Z+JK0GwR2T/Qsz3mO9ZAyHX5GV
	6SlUZDS0LXiHYJkl4ykqnKxdWcOhqe+fPCtdCTpkhe5rhe+YsalXps7lYWty6Jb8lYDss+Y1kNx
	Qvh9K2kTvyyVHaHlghDJvw2nCnONrwvosX9iq2czwnjDuLsn/zuLeWa5a7TZ86f3nX2zJFtbuG5
	lMHql1rDDEO7rzJ/xzT2pXxhKR/NfjIUyJz9mCkLsnj8Anh1OSBTJMSU81Vhd2SpJe/qrtANLrN
	LKpV8simWRbJRCwWd7Q2cVuGpqPQat80R8+o3mBwlZD2taUiM42j9VH0XNFQ=
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr16714157eec.4.1798194747381;
        Fri, 25 Dec 2026 02:32:27 -0800 (PST)
Received: from tmpuft6zc73.eml (209-87-93-164.client.dsl.net. [209.87.93.164])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm22938200eec.28.2026.12.25.02.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:32:26 -0800 (PST)
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luke Howard <lukeh@padl.com>
Subject: [PATCH net-next v5] net: dsa: mv88e6xxx: size ATU snapshot buffer and
 region by num_macs
Date: Fri, 25 Dec 2026 18:32:19 +0800
Message-ID: <179819473969.28596.9228144768098135270@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Luke Howard <lukeh@padl.com>

The ATU devlink region and its snapshot buffer are both sized by the
number of forwarding databases, but the ATU can hold up to
mv88e6xxx_num_macs() entries (which is 8192 on the 6352 series).

Fixes: bfb255428966 ("net: dsa: mv88e6xxx: Add devlink regions")
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Luke Howard <lukeh@padl.com>
Signed-off-by: Hanyang Zhou <justiceupholdyqm@gmail.com>
---
v5: resend; no code change.  v4 was submitted through the Gmail API,
    which re-wrapped plain-text bodies at 80 columns on delivery, so
    the copy patchwork stored has the diff lines split.  This revision
    is submitted over SMTP, which preserves the body; sorry for the
    noise.

v4: resend; no code change.  The copy that reached patchwork was
    line-wrapped at 80 columns: long diff lines were split and the
    blank context lines lost their leading space, so it could not
    apply.  Following Andrew's suggestion I sent this revision to
    myself, fetched the delivered copy and ran git apply; it is clean
    against the current net-next devlink.c.  The body is now
    base64-encoded, which survives the round trip byte for byte.

v3: regenerated so the patch survives mail transport intact (the v2 copy
    arrived with the leading space stripped from blank context lines, which
    is why it did not apply). The base blob is still 124f986 and the change
    is byte-identical to v2; there is no code change in this revision.
    Added the discovery/testing information requested by the patchwork bot.

v2: repost of patch 16/17 of the July 2026 series

    https://lists.openwall.net/netdev/2026/07/03/134

    Rebased; no functional change. Reposted with the original author's
    permission.

On discovery and testing (requested by netdev-bot):

 - How found: manual code inspection of the mv88e6xxx devlink region code
   while reviewing the July 2026 series. The fix was written by Luke
   Howard; I helped with the rebase and repost.
 - Triggered: no. I do not have mv88e6xxx hardware to test with, so this is
   a code-level fix. The mismatch is static: the region is created with
   num_databases * sizeof(entry) bytes and the snapshot buffer is allocated
   with the same count, while an ATU database can hold num_macs() entries,
   so a region access beyond the FDB count walks past the allocation.
 - No stack traces or kernel messages to include.

 drivers/net/dsa/mv88e6xxx/devlink.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/devlink.c b/drivers/net/dsa/mv88e6xxx/devlink.c
index 124f986..add1811 100644
--- a/drivers/net/dsa/mv88e6xxx/devlink.c
+++ b/drivers/net/dsa/mv88e6xxx/devlink.c
@@ -380,7 +380,7 @@ static int mv88e6xxx_region_atu_snapshot(struct devlink *dl,
 	int fid = -1, err = 0, count = 0;
 
 	table = kzalloc_objs(struct mv88e6xxx_devlink_atu_entry,
-			     mv88e6xxx_num_databases(chip));
+			     mv88e6xxx_num_macs(chip));
 	if (!table)
 		return -ENOMEM;
 
@@ -776,7 +776,7 @@ int mv88e6xxx_setup_devlink_regions_global(struct dsa_switch *ds)
 
 		switch (i) {
 		case MV88E6XXX_REGION_ATU:
-			size = mv88e6xxx_num_databases(chip) *
+			size = mv88e6xxx_num_macs(chip) *
 				sizeof(struct mv88e6xxx_devlink_atu_entry);
 			break;
 		case MV88E6XXX_REGION_VTU:
