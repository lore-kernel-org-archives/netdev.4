Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751845;
	b=QE4gmZ5ftdJgM2hW/hhQX0hAqQbMmiHeNwIT9zKkIOXSd5aYGfo078N1zwMDHVfSqnX6
	 cvmyuR5HaBqCmSjA0N2osQ97rEB+GYqofGCGioiCaTl67v75qyoofQXaCeIXgs97v0W6y
	 XSANxeUiEEUdlsiHqqrq3ez3xEmDT36WeEPZDx2gZj2sR/3j2X60kQ083q2QGHTHF++3S
	 JChW4tZ4UPoagum6hev+TlFy+rLbWIxja1cf1glrg93KVktYHycTbOOijhWHOqOLm9J/T
	 ACTIs4wh9+V0URDPfxwP/pxY2a9v8yR7YfaSvEon3wKdwCYnOadwi/YkDVezkmgjDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751845;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=9ssSc4OaHtNkcDRuhkivoJly75xlijEPEZXE6ntelMI=;
	b=aT91LTCHMvFfamu3Omg+BH/4lipEqxYilmt/OqxbLHKdlTl7rOnW867UB3+gjy4Gbujz
	 Z7V8ZCNSxG8SShHFkWr7f5EgjubuL6r0Xu3P3Fo2rflFHZ/zp5dHbiIHBvxA7Hm9mOnQx
	 GRVAOQ0r7Nitj7v9DXg57TQGRE3xY2Um8mkx1IOPlTS7ww82dYWvDBfaf2RuJDSlFMXo9
	 ALnNbzH9SH7NwVMQY0jg9dGPctMYOqWyGI+p+AvqgKHA+rftQUUvDl6Vu7MpTG2NXzsvl
	 TtdoGD3j6s2fPsDQoElAb5QZtVUc4uHvPISSGC5Z7eUzx5FEI8wSXMXvrx8wtJBE+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYHVtXdr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736B4606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYHVtXdr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC861F000C4;
	Thu, 31 Dec 2026 21:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751845;
	bh=9ssSc4OaHtNkcDRuhkivoJly75xlijEPEZXE6ntelMI=;
	h=From:Subject:Date:To:Cc;
	b=YYHVtXdrOY82IT7aOhutMt82S6a3xuDzH+GkIfLRiS6nsiJzJOKE9JZ5F/PoavFdo
	 gsjrDVc2t3Ur3uhveLxJwXT5ngwTYnwXwNpxragL+LLDKjAyeTWcXwbbxwcNLJ2vkG
	 GhIzf2Qfo5N9ayO1hxJlz7yMe/gN7PacsBr9bVboAXMaLggFv/5A4uB+Fp4G+eo9R9
	 QWE+RpQQTp2peOQqDm3KOkskHHa9PYSe6vzRrTSCzaKv23EDgp180Di6YN1xdChZeO
	 bNcxjWznF3JgHN2D5wVSX3MOKsfRI8DPy3R6LLpAHzDEjQtwRKRRVMAmqOlNMwg8WD
	 4aJY5T+E6TUMQ==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH net v3 0/2] net: dsa: fix default and global DSCP APP
 priority selection
Date: Thu, 31 Dec 2026 22:17:19 +0100
Message-Id: <20261231-dcb-app-mask-v3-0-463ac8fb02d4@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NSw6CMBSF4a00d8w1tE0fMnIfxkEpF2hQIC1pN
 IS9m3SkxvHJ958dEsVACRq2Q6QcUlhmaJisGPjRzQNh6KBhIGqhueAaO9+iW1d8uDShlqr1Vik
 6dz1UDNZIfXiW3BVm2uBWMRhD2pb4KheZl+l/LXPk6KUWhitnvKXLRHGm+2mJQyll8aGF/dECa
 zSm160UytZn/aWP43gDRzj9zuwAAAA=
X-Change-ID: 20261216-dcb-app-mask-635bc855e9df
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Thomas Graf <tgraf@suug.ch>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 netdev@vger.kernel.org, Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

Select the highest configured default priority on each DSA port and
keep global DSCP mappings in sync with the replicated APP entries.
Both fixes use existing DCB mask helpers. The exported single-match
helper and its FCoE and iSCSI users are unchanged.

An LLM helped out with the patch series.

---
Changes in v3:
- Use existing DCB mask helpers in DSA and drop the DCB core change.
- Split out the default priority fix.
- Limit DSCP reselection to switches that replicate APP entries.
- Skip unchanged mappings and undo only successful hardware writes.
- Check APP priority and DSCP bounds before updating the table.
- Link to v2: https://patch.msgid.link/20261228-dcb-app-mask-v2-0-77f6b3258096@kernel.org

Changes in v2:
- Prepend a DSA helper fix for DSCP deletion and add/delete rollback.
- Clarify the development RTL8366RB reproduction and KSZ9893 results.
- Describe bitmap semantics for FCoE, iSCSI and ixgbe callers.
- Target net for both bug fixes.
- Link to v1: https://patch.msgid.link/20261216-dcb-app-mask-v1-1-c362715a7c8e@kernel.org

---
Linus Walleij (2):
      net: dsa: select the highest configured default APP priority
      net: dsa: keep global DSCP mappings in sync with APP priorities

 net/dsa/user.c | 134 ++++++++++++++++++++++++++++++---------------------------
 1 file changed, 70 insertions(+), 64 deletions(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261216-dcb-app-mask-635bc855e9df

Best regards,
--  
Linus Walleij <linusw@kernel.org>

