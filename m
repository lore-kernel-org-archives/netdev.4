Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185941;
	b=MMXMp2JmfIgbhVfxcUPfngVMGgqtIhHnEl5GI2fjF+v8kJpx/aXZTiI9mdPaLxf8jmFo
	 V/HcLjd2MxGA8g5X5kdmWZhNX1IIhqt9E/6EvjDwWtTXUpXLGaGl4wTfmdKuQoteJr2UM
	 IH5xTrRLqqT6NHgub04ArGlPjusxNXZyVM+2TZSEvepUXwFNozPvZ9WGFxMkNTk2eEqRw
	 TMEJNuzB6zbSohiCKn81GNdqGYtz5f2kpr13/uC0Uo+aDE1QyPDnBkY0cWah/JhHVi+cO
	 MwJay50YDb9lsfm811eHFqsfjB+HYE+APSx2CvX1GpzZBofQg0I1TX4xrBRW9Ok/7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
	b=FJr4JPVX5MVn+lISE96LQ9HXscfbXqa83wN5NUwKkFH7Ynpk7n4IkHGYvTzGYXZsHt2t
	 dQB0aqh40lISTCNK0d4h9+Y28au3CWd2NkveBUDaAAJcLG1fsvSiX7M9F0PQIta83xEUW
	 0ei4HW39U3ycAKd9v4o6SumutdKoh5fswCLGtRQqEMa0Hjd2GfDZclnjrjztLZ8N7wcJ0
	 VCuhYhJakJwGqoe0D6gugt/HGXQ9g+1J8uCCL//RY8wScHRaROcNQ/QIvanIlLhNkHE/F
	 SJ/xz6Cg0LOuh+a/R1qDznw+ZsiyhTmls5tI28o4sv0xyPt+2OoqIko98dxU6pv5yOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E897B60A2612
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 04:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E897B60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=SutZbaYN
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so365383eec.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 20:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185940; x=1796790740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=SutZbaYNuuEyEF3BCFy03q4DVOVXXF96356MfVdl1PSjX2Y0YaIqVl3wL2z/5pO4OU
         LtK0r4nRLu6F7HMscAKpl9dfb/S/3zJAnae/VU0FXsS9SMYVpanjlpTsr+DUi45m7hGr
         cqTZ+vIS3rAqoFay82QUtLPe5DS4oehvo1Gj5xJ7KlRSjYCukS01xVYUiN3nKOaMpiex
         SFR7GjPHePuUnfz0LBlm3lo2Wt89E9+PrtxzXZSW0cgi36e5PKTeajhg7e/YYicu4CuZ
         Jm1EbM8qhGRCHdBQXyI9tPydCZ8+qmr8GeMw9Gvp0PsjVw7R4psVK+XNQ1ma5lZS1afz
         09mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185940; x=1796790740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6U0TM4SNublGvdGFRTsgEdHGQj68n9FP0Hlxu35WdaQ=;
        b=p7XTTBguIgGQQJhWz54IxqXKKoPc5+X4wXQFKRpJFOpqtuXOkn8mRjUO0TRCfKIVb1
         DhYe8VP71+Of4lzuWG4z0+ILVkxQmHhAS7gvoLaZu97pHXMGOkFzWhogA5BTHzFH9cZB
         v7fO1LsLVNAXS1SGRqm7gICuwhKmKpIqbLLUFcTo1CjYCwZgQUuhRPTvmTF23nMDWuk+
         Q/Kg6HqSQVDU+UidM8Nwww5EpmtWJN5pL1TL6vm8J92mdH37E8Xv0sptrKacC8CEUr+7
         oA8p9xeHEM+UNn3/zYW4KEncHt/Grrup6jEha1URQmpfX5XPRQTnQN+xE0ZcUGdB/6gY
         +CHw==
X-Forwarded-Encrypted: i=1; AL+hErHoDIimL+m3LnPHSfrtBH1ZDJR8L+LSqzaPotTs7euxEbjYzM1QhnlQELIdsXlzNiKJGXrKSwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eXKVizCe/fOb9toQQh8D5bl59bMQ41QxmQDSNRhClv/szjUrZ
	Q/S71aT083WMg6G5HkfUxTg9W8WGxUan5GPBnJL6kxi1nDagHHPEKWL2LDWFRhS6Txk=
X-Gm-Gg: AZFdTZepKgBLpID4+fCcV4yltf1QCitVrw2j7sWyakKc5DlwLJ6nJ5Mw5nNRDO4r46f
	X/C47R7o257qCcORq+oR4YVWLJIY18APaxgRxYrNOLhy+Kj0UnsFn8IGEugVaInI+5aGgrI4SOp
	GxbipnJHNbk5d+zOgBLH6BXeBq03u7YkA7xHc5jLQJnc2ZdAuWBNcMbSBakMKiOx3gke9QJ+9g9
	/LlOyU18AgHQ4WCKYMNVveiviLBScQy0KKH/VSeA+yF41DyRs0GKshuzLFTZV2VZ4EZ5B+BLcR5
	iJfdX0DOg+kEkZqy7YZ2iGfQsnrZnAyFith0FdW8Pil0DjTvoVfvxwNeWhZJxXq5QFUalU/B+2C
	t+2dDDio1I83tYtSjPkxphsivxs1UFK5/U5QZjy7ELqqcmtGK5ajZmEgsIW3DMvkXFXH7hQFSvX
	VBWDRzomx3l3iNiUNYrXsoT2+Oir0Bbx6xJmzWzPM3u4JRaZASWoQnMJ2e5wt8WkbhzEokvlaO0
	tKptTtb3rmzhmxoNo0InxshPnibtLw/goA3E6CK4HYsoRlhRF0fHM2/nG/xs9r8bXQo+9W3Wc4i
	4ZKfDoDNUW4N6pyc0ivdsJcy32JIQrWU0ngodHj/dzTSX+oWHaj86Zcp/MZWmZRO/vAS17EN6cl
	PFjljR03pHEaPQclIGYHsUURTLj0=
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr24010425eec.41.1796185940165;
        Tue, 01 Dec 2026 20:32:20 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:19 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Wed,  2 Dec 2026 04:31:58 +0000
Message-ID: <20261202043200.286260-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl finds
no AMT maintainer for include/net/amt.h, include/uapi/linux/amt.h or
tools/testing/selftests/net/amt.sh. Add the headers, and a glob for
amt.sh and the new amt_*.sh scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
