Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756169;
	b=s9ZBef5D19/5/3l3hfZpTFuW/sHzHCDTWDCfuQRyoyEvvybSpXLXxDdYV/TH2DNRGL/e
	 lDJNvv98MTVsju09EFrqv+LYg8yf4VIqVfkIJjmM5LTKrfq7DnG+bYjraEUmhdNihudKA
	 LbRNvA+STxL9hN9ip4arEi29aUnObd0B3gLWlBl5RXzNlMaKi3X7Reb+cTJD9V2jucyS9
	 T6XJMGZwHOei7AoFsV0Lr6rpPyOUR2JBWHTa7uqg//2hE7JSX1TyIr3d6YIXH2RNcq9FT
	 6f3TJA9NwS+0+mgM3Q4I6FBsg9FENI4mr2byzQZVb5woSHxuDGgkhgyxVDdqSFgeDzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nWH9TvlS8na5VEunZAIP57oLBch+ze1wWzB8MC8AYuE=;
	b=yVC7bM/P7zMyShfhHu48bgO8HQsyCwqR/jaY2Pyi34vt0OYkSrgvh/5ngzXEn5Sjbxuv
	 lWPCWOTSOIRsUXXYl64PIWIatI4kndQOSdqN2HHXrVODo21ir9EO+Y0BOjz3oHchwvWJd
	 QjYBqGNs/RxNKLgEpzdEhyoQedF0oSuS0WHzY85zcayqfX48+1v4M6zy3LwsGWnmF1M/o
	 1kI9c0zv+UOtvT374oIVFE6bHJw96jlo86daaZpBIUYrPTtdBC6U3G7P2+olFlQVFBIcz
	 xP3BCFDSgQrTuf21u/m/FVMxAi6xokfPNnopepGeWpvrkmqpNEcUt+hbfkCZrzu2w+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FquHPHTx;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F4B606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FquHPHTx
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0458cc9easo1643075ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756168; x=1797360968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWH9TvlS8na5VEunZAIP57oLBch+ze1wWzB8MC8AYuE=;
        b=FquHPHTx8van+cMhK37wtrqugcaFFLRHITBJ6nuuEamH67vTLch9leIvAzyMCyTc2C
         9fYbB1wWif6dzSeSHSYzqo12AVf+I+cACi3xGO8ouRAEcvjuEBoz2/8Y6JvS+An7FDKj
         kxBi6nU+2Gn2W2FahA8Z+4xhnUqk3o+6ikYTkUBlrYBR0U3Jz2JoSGB6rkFjuXllCGIs
         m8XvQoCwzjMBEZ27stCV0eP+cGlKHfW2N1NpfLtVE1pXwEXxVDQWousfwKh1QnfhYKR9
         iCP92nczMiNH3dNSE5Zd0UczGk6zCwZp2q5co6C3g9x0AjyYtIJI0Vj7IeiaD6DA6zwN
         1GIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756168; x=1797360968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWH9TvlS8na5VEunZAIP57oLBch+ze1wWzB8MC8AYuE=;
        b=scZkFsyp1KDnnF7PhY2/Qmxslgcxv6T74aMXB6i8m+j1wbBdNRT8qjwDZILVIG99X4
         EnOkwY5Aov0vZXo/lzTqUxbdPLaEM9kp4MxY4GTzt3WUYNCYqBeHK09/y3b/BaZCP+Ro
         hLMtyTuAmrxciN8GEJDgxSx7ZnOnQ0xQFq1FEJ6NBXuf5AQiDAAWl0UH2DG/ea6OtpTq
         5Bgxtuyo+5nfg+NKjtjOFKF/t18Uv/LnaZkLLdON5J29LdZXxvsDVOSJCRwO+/zs2Q8/
         k4NCOdUww1EyvpBkWNL4Qk93KTXbv/53kg0mQe6mdaWOrqj4GSlSn/AoUX8dDKyIMYjx
         vt7Q==
X-Gm-Message-State: AB4q+uF+EAvdgsdj7/J+GRLdX817+4itdAWLVV9E6vfRkD5CdQkAt+Ex
	XszNvHSt5l8QcI5rbFJ8gmRgqKWMSXY046xZB1hae3UBgEansUgWVYTVI0DWi7aXejk=
X-Gm-Gg: AZFdTZefnoasg/fw/WMykLkAjQAbAF7lM5Xm3LQwppsnqGVVI82R5Vrq/CSbs62Vtib
	u8JlKwSdRe2Y9CvDT6L3qj1CztjMzFBB4sEdy4QjTj1OE+ezoPLwcIwFDF2S3s5arHWxjb3UBi+
	bSq20b/kcju0IbG5X8zcvhxY31F24tXrxK2dNN4a3hvk2qOlEcExYrnEB8eTkfAUj840o8vFZlw
	0wDWNl3z81r3hyD4kCFujmUOYd4ycb5Xu/Xnor5cfb9me6EPeP8ZKuw4zc5SHkFkTegWhcpDvn7
	0scMkbpcswesUiDK/1/dpuw4uMJn6wLRFoCKSONAu2pJMgy8lMGy35YRcR2eN82UhP4Sf8/jbyQ
	CuOOdvzXpeqpPC35+20PRPteTWLtuJaZxXlmDerpfmykvu3/ZBOmUaxi+BCTz0rH5KRaC1y5YcP
	fx+dYAGltxhVYBsQd9meMW8gGoPRK1hPhzNVC76z5CcwtoaLEDXefXXHqRs3PwoIjpNYX/G8eDd
	4ZIhIjymeMkInUtat2mqXjK8zSQgbK+YlrgMMvsuszzTiJX0CY/SAp3W8Mja9JhjMB/2w8zLdg4
	IyU/G0sdbRArA0lRTVK+M8uKirzQlJbdMvj1+b0QY9e1uQGHRN5aRrQa
X-Received: by 2002:a17:90b:2547:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b86f3802d9mr539726a91.50.1796756167777;
        Tue, 08 Dec 2026 10:56:07 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:6618:1232::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm148991a91.0.2026.12.08.10.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:56:07 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH net 0/2] net: dsa: undo a failed bridge join as a leave does
Date: Wed,  9 Dec 2026 02:54:19 +0800
Message-ID: <20261208185553.621547-1-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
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

dsa_port_bridge_join() rollback is not shaped like a bridge leave:

  - DSA_NOTIFIER_BRIDGE_LEAVE is broadcast before
    dsa_port_bridge_destroy(), so .port_bridge_leave() sees the port
    still bridged. mv88e6xxx_port_bridge_leave() and
    mxl862xx_port_bridge_leave(), who recompute membership based on DSA
    recording, then write the wrong conf into hardware;
  - dsa_port_switchdev_unsync_attrs() is not called, but
    dsa_port_switchdev_sync_attrs(), who does not undo its own partial
    work, may fail halfway, so the standalone port keeps the bridge's
    learning flag, STP state and / or VLAN filtering.

Patch 1 was reviewed as [1]. Julius Bairaktaris hit the same ordering
defect separately in their [2]. He reviewed patch 1, pointed out that a
leave also unsyncs the attributes, which became patch 2 here, and
dropped his version in favour of this one [3].

Target to net because both hit real in-tree users.

[1] https://lore.kernel.org/r/20261207022358.37700-7-mmyangfl@gmail.com
[2] https://lore.kernel.org/r/20261206100504.1409651-7-julius@bairaktaris.de
[3] https://lore.kernel.org/r/20261207104006.3783826-1-julius@bairaktaris.de

David Yang (2):
  net: dsa: destroy bridge port before the leave on join error path
  net: dsa: unsync attributes on join error path

 net/dsa/port.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

-- 
2.53.0

