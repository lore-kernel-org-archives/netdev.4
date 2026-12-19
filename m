Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690814;
	b=qovwZk9AlZffpz0pEerNKngP3YF7kXMasUWZil2UzeFJrjw+w2QzWsdPZCH7zWGCuBhU
	 M87ytPlO/15xNca80GIzINJVweqoivFbxaDwf8y6x5euyrM9995PRSZ9rw+ZsSIj1UI1+
	 gKobITNT2RnYgiAuq2CB3c+X+SvRWYa4nCbe87LJn9bK3pI5fl5CqyeTKqX4hlimXH8PH
	 ZOKESBiHOA3jgP05OZOM7NB5Utw3GuPsZ8kkEtGmnDi/bcuDUmjkxSOj9nfRLDQj/44Yr
	 pFQauBKMNJhJZ6eWYt9GVC78S7NQXRqhuERXSIhtC9SJ+apJGW5iLvhp2hihDUEfklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w06qE1u+UpzVBBTNWiL3omhUxVdQ+pywOebyA2V4iyg=;
	b=ekw1EjaedHlydwFRYLASub7KWLqs7UYrHJSDErUF2g8Sg8oGOREg0gTCCYvuTya2FkzS
	 kHag1SqW8tQcjk8wgGkz8cwdtXZkfMBTjNPPKldNHFuwkxquemh+6Y2NqA/gkaOd7gygk
	 DkSAGgByy3g6xUQ0x674QsGmOS970GoceR/Xs0nc6DgTkd7wEQY80jJMxZ1RN/81+OAp5
	 E5HBcNANyBxQjepeFQfku4rhxmDBlmgGYQxzN1JJQWYT2ISu3E0YjJq3FiaeA5i3Cy06D
	 TYGgZcGlhOWPjTcH6LxD0DUShQlWw4lPQCPaOkvF7EDqtj3eGMuGnGoWy6EJSvSjBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EImGIDej;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD239606A68C
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD239606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EImGIDej
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2643335c88.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690813; x=1798295613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w06qE1u+UpzVBBTNWiL3omhUxVdQ+pywOebyA2V4iyg=;
        b=EImGIDejxgEM02D3uDSoR4dWrY3uBuL7qwOar511rTyYoHEo6pJoH0buG4jzMRy38H
         IgT1DmQk0KWu1couCAZbfPZI0ztzhHqJqr9sCsl+8CZyovfYjfl1+/IseT9MTbJ+0sXx
         ZrW2X1tAMvpt0moBPbxYTQgb+vj4qVeprV5VQZp9jtSw4VYj2zNyjAZjyUxCHnYCLQ6f
         9VACeXuVXaGoVmvxOMBVAMpl0iYE7JLzu6ErO765xK5tINJIqVksFympmvRTURjFTuWR
         eZId3yss8+iGVuBB8wV/KtB8j1LJxO2WEeLquJPnaY7wscs9144kDhNfC7dZQ2W1ws00
         0pGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690813; x=1798295613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w06qE1u+UpzVBBTNWiL3omhUxVdQ+pywOebyA2V4iyg=;
        b=W9RKBCGo85TGOBRNf+Dk9P9q1ZBbCkXTxZMQ8iDxOL6XnvkheR/eZvQHNkS8AO/bav
         +38o9AZTDLHpOdCmkrE+TSAw7U6bWXMZWo2WSGOZ78pJOKuvbKGMjhl15ScRIfpHfaT7
         crFuCPcqH8aEBNXHidn/rrn6mcaSgTpITtRvQisgc7KwKLr0nhtpoboouljuZtGfrrvC
         XeofVvmX0g2onxYnVLaQlUtFaCBO0RUy+zDhBmN4XHi0RUxzaF4Np0V82qDGX8IMaq6S
         snUYcKj0kndCrhHMrg9wihYIezmFBiAdQbTmb/eIqNsu3OFDUPxmCaaglaQikHALwz44
         /2zg==
X-Gm-Message-State: AB4q+uHMpdhjflsvOArEJ5DyO9tSLgVaduYV3e30GknrJHD/34TKw2Hu
	4mEg+kZamrmLEx75EK+MhfS/maYvGA0+ssBqZfr3lyipN/HugOx1FJf0y9IY4EBhuhU=
X-Gm-Gg: AZFdTZf+7j0b5m7OcQ+N4emk0FngcCXyD/hUFqIq0za/XTuR//WgK2MZ1Nk1JnhX22A
	ACXwRXXlODta4cN9TmDrbtT9k0DcijBV91T4buqBqfhuE2T0MJc32eLb60cBCNvQ4Rhm2tLRPeO
	9IA9EnzSGg+YykoBCtyOnxJl80Z91C3FafJvMFb7nI2pLscp+VUg0H46tzP411lBQLbR/KS3s0/
	5PmgG0SCVJz64NoVu76GA8c2K5fx7Oh6OXwfmJh7I/TX+/U4CAr77YkCBAt8gC/yDyfHut2hcLK
	5bKk+4QpXpbV48BU9Bk21Z00fz3ggHOcIGbX6dDhyRQVQA4qgABtrwcKpu4s9DdVB2W5XusD/1x
	WadWCSeWonRf4tge7Ic57rvNqc3cIJGxFFsTZhCl0EhP3jOqTsftYyz0d6NNBVbCEAMNokItD81
	HlSp2oyBTbY/Pn8VjBds90Gj5AAod7mfpRYqODjZyayGu659GRwWWjsK+pUTyFxKTb411ooUWey
	T/O+AsIxzVCvj0OWw8cT7nWC1WoEqqxiudUPs2aJ4Nc9t74LMZFUxjCkXq8QV9G14lqYtT31cot
	ecZ/8D7VJIDXApDuEKpSYp7WUiH0mrw6gWbCtF1wVstP3OhN2Y29jMhNRJObiPi97ZZm+YmQhw4
	8yQlYTVtwbIZzCwCt7tjrzNXiri5ngIohFe5TGGGb5UejFXYx22Hm9qjNffc2/8P8pSDvbHmhw0
	3h+1kwGn5gn56S1qELZhucRXFfhghbKESICqDssMo=
X-Received: by 2002:a05:7022:b1a1:20b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1c1c1fd8681mr1463049c88.7.1797690812824;
        Sat, 19 Dec 2026 06:33:32 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:32 -0800 (PST)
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
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v10 09/12] ptp: ocp: leave SMA routing unchanged on repeated DPLL direction
Date: Sat, 19 Dec 2026 06:33:15 -0800
Message-ID: <20261219143319.46964-10-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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

The v9 Sashiko review noted that requesting a connector's existing
direction replaces its selector with zero. This clears auxiliary routes
even when the request makes no direction change, and can re-enable a
disabled connector. In a combined DPLL PIN_SET, the direction request
can discard routes before the frequency operation or overwrite the
result after it.

Under sma_lock, return success without writing for a configurable
connector that is already in the requested direction. Keep the existing
fixed-direction rejection and the behavior of actual direction changes.

An out-of-tree host fixture ran the DPLL PIN_SET dispatcher and OCP
callbacks with modeled registers. Starting at PPS1 plus TS1, requesting
IRIG and the existing input direction in either attribute order now
keeps TS1. The fixture also exercises unchanged output and disabled
connectors. No kernel changes or physical card were needed for the test.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27470197/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index c04ce3d46766b..727f00a3d10ba 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5891,18 +5891,19 @@ static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
 {
 	struct ptp_ocp_sma_connector *sma = pin_priv;
 	struct ptp_ocp *bp = dpll_priv;
-	enum ptp_ocp_sma_mode mode;
 	int sma_nr = (sma - bp->sma);
+	enum ptp_ocp_sma_mode mode;
 	int err;
 
+	mode = direction == DPLL_PIN_DIRECTION_INPUT ? SMA_MODE_IN :
+						      SMA_MODE_OUT;
 	mutex_lock(&bp->sma_lock);
-	if (sma->fixed_dir) {
+	if (sma->fixed_dir)
 		err = -EOPNOTSUPP;
-	} else {
-		mode = direction == DPLL_PIN_DIRECTION_INPUT ?
-				    SMA_MODE_IN : SMA_MODE_OUT;
+	else if (mode == sma->mode)
+		err = 0;
+	else
 		err = ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
-	}
 	mutex_unlock(&bp->sma_lock);
 	return err;
 }
