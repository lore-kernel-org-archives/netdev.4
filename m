Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702797;
	b=HS/XGqpbzoxhPTz3NSLVGIhRiF4ujiSGN3l1HlzvCOnghU4qyVcc2mva/SrJ9cN3H9qH
	 Dk0wYQrOLrpOEIxWs9B1fT1LDcu19Gv6vJAQ7mfPp8C9OsgwajKJiBYb6XULHXkZ5Ls2C
	 ZpE15C6xgzSJrHVfEB/7SKNtzfRMnwUJe2dS8Pf/OPqnzju23Xc8BrkeBahP+FNNUmKCU
	 P64ebz7cv+Rbnsk3IL8CBLdAB018mUbdLKyuIt1Vq/qtyRd9BQialWG5FVGILT0G/zSN/
	 Y8NBXX3Npi5Z8RJAdzehmWM5VqtDOOWHeLBD775GUM+InJuH1Gvd4XUZQWCJpzPQSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5WYLv19+qlmr44N9yZwo2iG1c/r4K2mXm+XgGrcP1js=;
	b=RWyXQnu0jOiQjDxYAWRx0+lgWzDmI9/gkTvKflPFMMbgsGKjE/hWC816QF/FjRbU+gak
	 ZAblFa6uhDaBglnk7k9vs+1T8U53avk/3E3HBdjJezBqSfkI6/JzaE+8j1ARiflmznxrC
	 xH3mPnq4Up/7GEWjjIcRc7FjrG7vaKRGtCUTCQNHtADKb1d1+xDefs/zwaMYWBtJbmh0r
	 VFaQhUqorVMcNJKn3dROl+aV4rx5btbAnrOcC+CakBv2j2//XrPr2oay/1S5d15OBUXy4
	 zkb+WgwwM1Jp3PzBHUa5L1Q2+ZPxsXiCk5kH9uz1ZPNPY54S6diWZUz4lnPvoSHkZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4BX9mip;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F86606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4BX9mip
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1044607c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702796; x=1797307596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WYLv19+qlmr44N9yZwo2iG1c/r4K2mXm+XgGrcP1js=;
        b=B4BX9mip/oW7+sVNtm3Y/4K7HOi/Q1mnUzEgZr7BYA0AZOCIDJ4VHN/d0dyPbYU2//
         SlJcAlBaz3SI4SP1o7rbIDkXDyKlVpk4BmXFXN6lmCe8MXBtpsE+i9oHdb1cX4nicNPq
         jDQbrIJ+zO8HXNHNFBzpHI+q3FzkQbF1y8XU708QH4f1k5aNN39y1crDj7aNYx+3JMGf
         gNHEdexFXEquSu4kJqvUKUTQWkgCcWsKdKTmNbK0byj54tj4eBonF4ZfgHdOE6Xqhdkm
         lrFTLyHFryr4bvFNggFHBeMwGMnPjvO6jKoynFYa1rh4Z8I/evO6yRP+Prfn8O9xeG59
         3odQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702796; x=1797307596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WYLv19+qlmr44N9yZwo2iG1c/r4K2mXm+XgGrcP1js=;
        b=sglXxRWhQHR/uam6+Amde1AIRBio1r54riBO5rCeY/NhbMWhpQgcNI9pohKflbeMVv
         uvah9+D5ssWDFAeCv8Bg3kI1haLmjICNT0b5AS9MNO6peFsoJ8zAcC+/v4U2DBcb8uGy
         O540Dge3DgioQVe4G26utsk1EkNJEtcaczsV7d6zlmeAclhUdOpI2WTmNpbxQj0p+xlf
         31rGMUsaElovfAn6/UK3RF9bHHXrPxczxbz8F+01zeKXouiMIR2C34eGWL2EJSoQfdiC
         Ed9kFyNZQuyR4YAlJm30ijxTJQHpoJwlPjiyC81YAHv7cpR5r/THpeZhVi8JZnwopiQE
         C5aA==
X-Forwarded-Encrypted: i=1; AL+hErGvTIEEdREJ5upQDLek5dgyECASI6XpmsxAXiPL/xVh15AiUpz4opAmkjwzveBLa6iKXy8oH6Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KJvZlFT04zlkNOAF/MYnMX0bGjzxn4q8gLAMRGqrAupbxXFXP
	At93dfpz5Knl31MfoLcJTZIKxR7fh5E1adFUy1TMHfjZ+j7ixCRXCPI=
X-Gm-Gg: AZFdTZe9JHyAbgl5aJXCcznvuMObRHqsM96Z0TZY/wVe/f0Z5D17ymn/a+NvJd7DOEA
	3o8tD7GVqY9EmuiBHtVc/0qJ3gG9ahuxGxu2GgWS4pjq1WnDYfqBrNo/5Ziqvcflm1RIyPOLa4x
	xcDCpRpyAOeoCTtMsAlzF0G4FpqhSxby10vYYneeN6v7/Wx4VC/Pr2zf+ngGe+EYnp0Hy0xRgpX
	OueNyGg7aSCBFUiRiVCc8c380cWf/2Kgx4qJ2J3cZRVUO6Hw/5YtEVAlZ+1xlRrD5Drl1MEQkER
	3TPtqMB05FNINQ4ozImNxJnO0Uw9kjW/VZeAid3izSrCc3VKS1zw0iCR4P+OJK9LxRYx0mwKfDo
	Dz4z0XZWI+9und+RkmgwnXutjpg5uInVAbWzewPCOj0Pya8L27c5vtWMkFJkmMXNegJH7liWrFT
	TrTiK0cBg4YTvDZGUA5k+nYRjzHzZuq5PhqBnWcs3lbOWZu5urF4IJX5uDmC4So9RoZcRxpL6N3
	9fNj+0M+t0WC3wvbPyo3f50ATfIx//wQqo5CA6Z6moTQQZHqAK8m/vqWu9dVs6T80y7A4pcUISm
	N44KBL2mDze5VAxOrlBeP287
X-Received: by 2002:a05:7022:b18b:10b0:1b5:4b48:b9fb with SMTP id a92af1059eb24-1b5d705e190mr11870418c88.5.1796702796384;
        Mon, 07 Dec 2026 20:06:36 -0800 (PST)
Received: from localhost ([2a09:bac5:3fad:11c3::1c5:172])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm5706670c88.5.2026.12.07.20.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:06:36 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Alex Elder <elder@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ipa: ignore BYE for nodes other than the modem's
Date: Tue,  8 Dec 2026 09:35:36 +0530
Message-ID: <20261208040555.11901-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
References: <20261207034316.310232-1-muralikrishna2444b@gmail.com>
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

The Sashiko review of this patch makes two points.

The second, a BYE from another node clearing indication_requested before
modem_sq is filled in, is the case Alex pointed out; v2 adds an early
return for it.

The first is right too. The server and client handles run on separate
workqueues with nothing ordering modem_sq, so a BYE can see sq_family
set before sq_node. In v2 I can have ipa_client_new_server() set
sq_family last with smp_store_release(), and ipa_server_bye() read it
with smp_load_acquire(). The memset() in ipa_server_bye() racing with
the client side is older than this patch. Alex, would you rather have a
lock across both handles for that, in a separate patch?

Murali
