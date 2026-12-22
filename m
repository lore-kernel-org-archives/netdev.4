Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920588;
	b=yqeK4gXXMSpUCULOpueSdNmmm3lCqaRFRQzA0hdj5hLRnMSIQVWz6wzVhPC41hXM1J0O
	 PuJj3EKTTky+WQo9TI+rn5/YaLQC+ChbMSKHzyyAG8fiaKBofm/c1Mrl8gDqZUWJ9O4Ie
	 BVaxEZgG00Hs55Y2BrpKEbIYwEE733LOQZEmcOdUjqUpl1xyY35UIUP+xrmFinC5r1h0u
	 c5qv810FGcNfx3CccoB9NpZDwjwXbU0KOGfZmvtbYNr8p5aIJoZHxPEXJYmSQ+oe2xUdo
	 GnGcnx4Eq7c7o95ubwV8FGonmibaXZRifWt4r3LTJGJf/yIAgWzxkfJqcSkICLrQnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
	b=Bbv4/fBWInmXdbgxoOOppTr25xJW1vdayEKBFyeTm1w9jeCGhxRU1LuuIfhn402nxiQB
	 eaTqllnwMRU7cWbH7w6oMsZHRU8oRGlcvfzafRfgZeH5uMEZsesm0vt/uiavRD8+BA+B6
	 vxTe4TAvcmSIIU2kB2eWJB0Uh/XbGpVOOZzAKII6J7ZpzAttRj2AvSJfdy+Y4pV5oG2Ko
	 08FmiZnfbIQ+38KTHaR9/H9EboGOZMnSvqGZnSGVV6eIgXBSelLaorvfhx+xM0I2aqG29
	 7ufPmeRoTrFmUyN1KDbTaaK2RvQrbGQNnkh2iu2suc7iSi5d/cQDHtq3pxRIr33gEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjsyANFs;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD303606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD303606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjsyANFs
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso538227c88.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920587; x=1798525387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
        b=wjsyANFsvmZOkSHwLlOQboy8QfVJ+Ic5xYtxlETow5m0705rUkN8hujiqwK0u8hblB
         4LwZV8MpjxpWn8eZGDxJ6hBr9FVV9Rzpn+pKY40PMcWjS57/OBSMdGz3cfc9XUNRkZUd
         tA8PP3Zrqvx/pnzi+78jprLrNncLioNktrhsD9Tl2AWe5hnIXJf0kY9wAUzqCObQSrkg
         uijCiikJfjswcxJqP6sRc+OvPHWnvZYNqVsyo4RuCW1MmeJs0Rj2ujbdQNcMrzUJ7gYE
         UBuopjrDFEWmak3sWhJBcjwZAkEo+XzvhjMPi2SEk/94InOD537I1+W3syaaFyH/KN+j
         I7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920587; x=1798525387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTJu3oc1+N9EcrNTwQ/yTDj3yqiMz2grl/WDdtpJukA=;
        b=zPMZd3k5FAe8ZWnpnMjPuRptv4piLG5YMBOXkbmOzg90XIb5jVe5ZXKcMD/JWh0z0k
         vbWu3XQR1KTOxVz/J3uq/zVEJS4sHnDgjed6VvQLRIDW4Uk20IYAc8gEs7lLA6wh1ZQt
         oBDP8SsvzxJfb7ZZ5YCWmmroTNP3zkatC0s8PhI+rXhjHAetcmOfN1mQBe0IcqU98lON
         /b7enk17x9Bh04JdHGyWhnROV1KjBckjo0Qby8QCCw6nLIVFpvrmiI7foGa5i2gzaXE7
         PbZ8llWZx40p4DFpr8aFID6ZV4gbkBDjMvvRW7LScO2uuThMW7S3sii1a6PvzyL1h0Lw
         qFtg==
X-Forwarded-Encrypted: i=1; AL+hErEYC8eW5E7wc6WAR+9fFf3mQWVSiKg5xm/mM+T5pyezq06vDGXHdN0ipM3g7h3QllSPE1l4lrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFetyu43IOZGy2SM+Qqfg1Q6ah2O4XtoyLKfm4dm1MCv5ohgI6R
	ASOj1/VyhV3HEDRo+Bn5/o12o9XEcFBw5dCxz6t2ay7WM5JTDLZ1TmY+
X-Gm-Gg: AZFdTZcNfIlajglNab4f4e+zTpsTqbO1sZKAimqRKskW7p9kRUit5WV9siFbNwiIjv+
	65HygCllHFZK02HsN+UUeJObOPRB8QGlglnXH2i+sNel1xkabBTcke4BJXuI1uDkxfPIVuk340f
	vaGA6GV0kfJH6flDA47r/RYqfsyUqBsKEOS8knAbOxmuc/LA/2MEiQboB/26pnrV7N+mb8jT8W7
	r0bZVWJo/goi3m/LxgZyO6hbpDfJWVQTBVogDwjdJnGh0zZr/zP+aZG31JPzUOwdPLVmCUtjsK+
	BWnI34r769f9RGK6u2Qg7JS0DSAq8sFaM2P65cJmVCIeRHHYbnoXxoGH765Nd77JaTr+FPWhbct
	+R3ogSu50wPk4+JdKBJ1gE82UKHYaYPWfevVKMT2u6LAyx0PUE5oPWPi9qk2haL3q2yqy2TqvaK
	1TVqWchJHhoMc52R7hf+JsaxtSW5T+ZMT8f6x9QBofQ5D3xdJAzBnNtuJj8guOPxriMjhaHzc6J
	nch6cFFFF8fAfj9wWMqvCAW+wUm5z96VZSZXOUDjUG4u3LDMQmDf6NIcPxN+eXDpM7qI+t3Cbpf
	lGk6OJ1yuZrh27uDcCTy3PylOM6A226DBFUoukGssMqBS/Km8FaHLfI8t5n3/eO/AsaU9RPbV4x
	COjoVXt6mRjseNeoTiSYSWuc5
X-Received: by 2002:a05:701a:cb89:10b0:1b5:5699:6703 with SMTP id a92af1059eb24-1c9b7132df2mr1138168c88.17.1797920586738;
        Mon, 21 Dec 2026 22:23:06 -0800 (PST)
Received: from lattop.tailc8f45f.ts.net (pc-132-5-241-201.cm.vtr.net. [201.241.5.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm32407764c88.10.2026.12.21.22.23.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:23:06 -0800 (PST)
From: Ivan Fedyunin <ivan.fedyunin@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	intel-wired-lan@lists.osuosl.org
Cc: Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH iwl-net] e1000e: add Dell Latitude 5450 to disable K1 list
Date: Tue, 22 Dec 2026 03:23:00 -0300
Message-ID: <20261222062300.62173-1-ivan.fedyunin@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The I219-LM [8086:550a] in the Dell Latitude 5450 silently drops about
half of the received packets once the link has been down for ~25 seconds
and comes back, until the port is reset. Drops of ~2 seconds do not
trigger it.

Packet loss after a 25 second link loss, on 7.2.12:

  K1 enabled:   42-64%
  K1 disabled:  0% (0 of 2500 packets)

Disable K1 by default on this system.

The problem was diagnosed and tested on the affected laptop with an AI
assistant (Claude), which also wrote this patch and changelog.

Fixes: 578294b8b60d ("e1000e: Reconfigure PLL clock gate timeout and re-enable K1 on Meteor Lake")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Fedyunin <ivan.fedyunin@gmail.com>
---
BIOS 1.16.2. When it happens, the link comes back like this:

  NIC Link is Up 1000 Mbps Half Duplex, Flow Control: Rx/Tx
  NIC Link is Down
  NIC Link is Up 1000 Mbps Full Duplex, Flow Control: None

Disabling EEE does not help. Same loss with two link partners
(AX88179, RTL8153).

Built and loaded on 7.2.12: K1 is off by default with the patch and on
without it.

 drivers/net/ethernet/intel/e1000e/netdev.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -61,6 +61,13 @@
 
 static const struct dmi_system_id disable_k1_list[] = {
 	{
+		.ident = "Dell Latitude 5450",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Latitude 5450"),
+		},
+	},
+	{
 		.ident = "Dell Pro 16 Plus PB16250",
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
