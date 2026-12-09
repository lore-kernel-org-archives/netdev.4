Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789362;
	b=Jw0hF702cNO8/00gPs7unBLHjcwAV+1m1tCMZ2YFKSqCIIxHHdg9+FoIbHp+RfBQYEfb
	 Sr531kMR7hNCHNqP/9FaMf5iAMD7Q0vkhcfhtcB9u7MZEP+E1uWZQQ5o4yhpA6SSNNwWz
	 GmllfPpYEtyUZ+KLdbswrMQgWSrre1/dFU/kmpDGh09oHFkDwVnAQf9sMl/HNUu2hfFeN
	 b7I5+ffEjqbOrxQ1qhB81EZGsxJ2npzAp0OLmLWI0xsT8kxFh///mPprv8oP9X86efSf3
	 uyv/ICtT3SGx+m1S6xdxds9a81Qk0pDQmxe5WaK+H1t0/EGqqAtr3BCQSQiTRzwNg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789362;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=M9msxWmTUWFYEMc2H0g4g7+JnSxCfKn37x1gk1NtVEk=;
	b=RGqqht00DzYEZSJqb2Ja4BKzbmsmOOV5I2/sSr2Mzvz0yu3vIgFeSAOTPXoQBCnl+S9u
	 GyfPHXf6DRbYMLrZJ38cOuCOV94fwaJlcUmC2mjdmobmyIJS3ROMyz5z2LkSsASHOLfWL
	 kpqs+7LYXpzL9dj0TQiAqWCCDi77aEmIuPdlsUQEkk2ZXgAQ+eHontftRnqwoOMp8czPl
	 nQ3JHctmIfQ19MXpuSGvRgH+TIXiH0Mg7UT0f1C2/sCIkHn/AqmD5vbu4hFMlq7+MTVig
	 tRwG2s+3ug9XqsvO3U49fO7MKm4rz3sh8eThzAldJCxkFbADqbV/iP90jZ7VwEbKIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tz7JUpAS;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61A9606A336;
	Wed,  9 Dec 2026 04:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61A9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tz7JUpAS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796789360;
	bh=HMBMbPHmtGzMIDuzNzddXiBP2te4/CD9bBdMhIJKupc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Tz7JUpASU0G8kchVjSwB9bkfwbcBw4iJwbLTD0li9LMhDzh+DMbHTQ9U24flVjPQL
	 5HeQ/OP/mOVerLit+NxFsXnyT+i90HWZJs0Qx6r1/h/QHPNFvFsh6ux53u3ArE6Y57
	 EcEhA+PsgLqbrBKVSBFm52QV4qsdE7buLFk+zUBCLzni6YUp1XZtwJPJGZYCAYRGL2
	 WEykOleNugjusXgmvsCVtYqVFhZ1gPlRYltw9x8olv0z9lmliM8A9zzk0WS6NQ2TGH
	 Bm3rdWMZjfBlfwhUhp2QQzz9bJUyBk1NXpKRSIOgZD+3b/VzbB1LJOeTM/lfIR7NOt
	 k4iU7oycehWHA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3468C17E3B28;
	Wed, 09 Dec 2026 05:09:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 09 Dec 2026 06:09:05 +0200
Subject: [PATCH net-next 04/23] net: phy: as21xxx: Do not write the IPC
 reply to a NULL buffer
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
Message-Id: <20261209-as21xxx-gen2-v1-4-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
In-Reply-To: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@collabora.com, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

aeon_ipc_send_msg() intends to skip reading the IPC reply when the
caller passes no buffer for it, but the check tests the input buffer
(data) rather than the output buffer (ret_data).  A caller supplying a
payload but a NULL ret_data would have the reply written through a NULL
pointer.  Conversely, a caller without a payload but with a valid
ret_data would get 0 back with the buffer left untouched.

Check ret_data before copying the reply.  While at it, update the
comment block above the function to base the return value on ret_data
instead of data.

As a side effect of moving the check, the IPC error status is now
evaluated even when the caller expects no reply data.  Previously a
command sent without a payload would report success regardless of the
status returned by the firmware.  All in-tree callers have been checked
and none rely on the old behavior.

The existing callers that pass a payload without ret_data only issue
commands for which the firmware returns no reply data, so the NULL
pointer is never written through in practice.  As this only hardens the
function against future misuse, backporting is not needed

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/net/phy/as21xxx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
index 0a64a9d6e1fa..7b5f7712e186 100644
--- a/drivers/net/phy/as21xxx.c
+++ b/drivers/net/phy/as21xxx.c
@@ -490,8 +490,8 @@ static int aeon_ipc_send_cmd(struct phy_device *phydev,
 	return 0;
 }
 
-/* If data is NULL, return 0 or negative error.
- * If data not NULL, return number of Bytes received from IPC or
+/* If ret_data is NULL, return 0 or negative error.
+ * If ret_data not NULL, return number of Bytes received from IPC or
  * a negative error.
  */
 static int aeon_ipc_send_msg(struct phy_device *phydev,
@@ -526,14 +526,14 @@ static int aeon_ipc_send_msg(struct phy_device *phydev,
 		goto out;
 	}
 
-	if (!data)
-		goto out;
-
 	if ((ret_sts & AEON_IPC_STS_STATUS) == AEON_IPC_STS_STATUS_ERROR) {
 		ret = -EINVAL;
 		goto out;
 	}
 
+	if (!ret_data)
+		goto out;
+
 	/* Prevent IPC from stack smashing the kernel.
 	 * We can't trust IPC to return a good value and we always
 	 * preallocate space for 16 Bytes.

-- 
2.56.0

