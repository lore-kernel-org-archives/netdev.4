Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736758;
	b=VbxOEueRq39oK/Ra9t6/qQ6iWl8m5uDJE4w/Wy4ZVgGRq+gBGIQwU9yOY87QeKBIfHJQ
	 eh6HwYIjNE+VIsUBrxud4v6MWc2WwwuPb541jsFixu7j1goL52PfZFwve/DUSMjNH5sFK
	 /TkW7JQI4Gc5V/1BqUOdacI9f0CsoPKwnc7PGob7qRQA0FVnk5v/wIFdsAWipG+bY7pFA
	 e5aykpXGOW/y6FITNHwTUBaNZ4I5ziCyMN4Ky9ny0h/JUCKHAS7IvQAbT4/m0RhILjjaN
	 UapF6CySkwA22xydCKh4VdUQWkeoy5qdQi3fEMQ0I8m++pkEmTWfks8QNJrWVydo3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jU0Ic5MbbgQaa9mB1c1S1y4BKHW7M4r5oEdAsluTzpQ=;
	b=c8dTzUt8KATp8G7fMzRihJCNbcPWuH5O4DhZzXVnZd7GZH5R5Zs476FEq+aNatUOrRZb
	 nsSIwX3k4XU22JxDlJRXvmxlmf6/YdwP5LrAvmnSKoxA1zHy+kbkOF6HgG3SIfZBkOXLA
	 LoU3kvYEvyTeI0HWHInJWf1G2g4uvBQX1TDrIt5I9Gil/BCWbHpuGfepv1fkcXjdmUjpk
	 XMfs6GNqpgLsN5jBqKKLNyYMBgC++dhOKttBQW4aOjvJcU8Skp8RQ80qHoUzz4MjetzfJ
	 XeJOGYdLWgLre7XzsaobhzWE5sgXxrmx3uHojvjFe1YbI+gCwlgsiB6B04xVNiUvTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUe7qdE6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46500606A689
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46500606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUe7qdE6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adbe81e8dso9777639eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736757; x=1799341557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jU0Ic5MbbgQaa9mB1c1S1y4BKHW7M4r5oEdAsluTzpQ=;
        b=HUe7qdE6s4MSHfDDQJ2Erc4tskG922ubdHL59cDYyBRiW/kjQi/apy14rwwnnzGJLS
         PoDDvTCA1+ShjTT3Rk5oMJKbC4RqU+oazPJ1ToCubHFEB+RLoaMRxo3JErPu5gFB7318
         1Uk98Q1/nrWvyMDnR2DSEnc+BGI63C4Kt3n/z3zJ1MK92kyTuDN9btn4znu2H6MfnQd7
         gaaxz2taKy8q66DtvzyUr0b5ixHW4ZpfnVmSIMi2qmUnng7XYhoJAFK4JRFQK2tKOKrh
         Y4enH7I802b/dhbGru1B3Y8CTQsguuSgn++snYu4oQmKbaqD6OmA222KLegfQ/1ZFRsp
         zT0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736757; x=1799341557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jU0Ic5MbbgQaa9mB1c1S1y4BKHW7M4r5oEdAsluTzpQ=;
        b=CyZY4m6ufIy3z73FnHO6KTDA62388MVfCNLZJ5m4utoCmCRAnFzRagK75hQ0zpcTyM
         vNkKgNIhcow+AL4GDI9E/RSwvh/UvXlL+2wONpAerGvh8SiQpwBxLzb7meOZQiWpopld
         ufk/DHBSCR5IifJatCqd2rCryMVB2TtvEPC39LbCy7j4+C2A6Sp/rBI2qmTEHfe3J/8c
         LeZEMJfoCDkK3dU8dE/CSERYe3HS7E2oaeOMKhybgF8Y9Tbtjly+XcTxBumyQSZ9uY0m
         0+qLNlko1kL2RpY3q4r6VoDMuYM0cBxJNXcLgw/bZ+vr5wwdcURcA0cYpkjb56x3s7W5
         RuOA==
X-Gm-Message-State: AB4q+uE6U5KNLevZAOttnFtcsr3k1LJ+V4XZ5WFoF7bw98vO7T39smUb
	pDmL0zxfVEMQQiUtauAlXp93nNfIAdXVA4f3CWNyfpu8Q1RUW24c532O3kiMnEEQ2f0=
X-Gm-Gg: AZFdTZcd4Jr8O7TVTXoUzdrxIJJ0nX3Cb0Glp5T9dNDnjuSoJhYmJrC86jEZfyB7BEs
	1nCqsR65IrU5A6evE3O9b5j6fnSHqMTLzlQucV6xnFsLPclFW8oFk4MmRLzPN6ZdsVeoC5lgiBV
	HeUBtLbSWRqbAylOES/4fzA1RZxt7Qa0NKIDBwxVx9M9pP80zZZiq9TvIDjn7wlzR6hJjRYJHL3
	bspOrVpYE4GZs1Td3BGLvcBtTc7onPNFYii5643tMMVAWmAlcGIT066HNkfL5XNF4nNrOJ+dNd/
	8BIr+T9Gd8gJFR8i4WQHOKC/tdZHGta1/q458E02sLpZfIVgCQac8UT525sgy3RXW52Sgj97lIK
	pMSJBckRqyMpLI6tack/eX6m8i8J3nnX4mD9aqWI76m+SSM0XNq0SLir1H9eGdPPSN64gbFqpPj
	WXGgfJIcFLSWr7fl00QJZ5foi2lbXUTwHCKPDO8YPGgE9MAW7Os5oluJqHKTIbGr9nlWAjfXxYD
	1aHkypoTxkwUkc30Z7eGJWK+YO/cHVcj3d9DN/Nxp6sBubuexiIoIlUzxyvL6ck/1yxbsOL1CWp
	9IRJSM221NCOVtECzJ4Rw+x68pYBOVy58iLtfZ6jjHokH/oWFgN9svGmryrQ8Wtfn5+zmIrQ4jj
	AAbZbqQmP18Hbzdiwi0/gXF7kYOyF3eqj9cPj8D2bZhGWZmPu3Rp5ZOeWIV3IntFrCaiyUhrSPf
	4WLlT4tuVBdCovwLS83AVLevC80vdIqKjdmFXLPGQ=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr42637346eec.31.1798736757258;
        Thu, 31 Dec 2026 09:05:57 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:56 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v11 6/6] ptp: ocp: leave SMA routing unchanged on repeated DPLL direction
Date: Thu, 31 Dec 2026 09:05:46 -0800
Message-ID: <20261231-timecard-ocp-v11-6-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
References: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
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

A DPLL request for the SMA connector's existing direction writes
selector zero. On FB and ADVA this can replace the active route or
enable a disabled input; on ART it fails because zero is not a
valid mux selector.

Return success without programming the connector if its configurable
direction already matches. Keep the fixed-direction error and the
existing handling of a real direction change. The preceding ART fix
ensures a rejected mux operation does not leave a stale cached mode
that could make this check report false success.

The v9 and v10 Sashiko reviews identified this behavior.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 91440c8..09db29e 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -6019,6 +6019,9 @@ static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
 		return -EOPNOTSUPP;
 	mode = direction == DPLL_PIN_DIRECTION_INPUT ?
 			    SMA_MODE_IN : SMA_MODE_OUT;
+	if (mode == sma->mode)
+		return 0;
+
 	return ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
 }
 
