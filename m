Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017807;
	b=gLsKa0N9jyyZANpXu9+JLTE8jeo3EDfUdY8tYx2nAreBL2LtKwzBGh6Cx1OSzCx/e2G9
	 x+YYzbkbxteAYDuOc2twHP+ec5Ra2Y4CFPi9eOhtb3CKDnFQng0hJe4FlLczY9faSZ3Qi
	 t3O0Na1v1vFJwqhpEe5j8KCNEfwsEpz5fs5qUryA3XIxgOtxhX7vaR9n7neDuUOaGf+n0
	 npLesQhNwIbjx1WXdymEpjlpTopaxmURzvhqeojId2OxqvAetK1G1JGpz/riyARh8pLck
	 A7tpD2RaGSg3Ugwc79cCHw3cqdqM64rA9tb2O/2dPB53lesygIaw0nmlXO0DIsW+z/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=A9CHm2lDx/gO6oKIokrv96xqTk97Jq7638550iyK/pQ=;
	b=nkb2bJJ2hy5cnawR8FSy8HYlxsjbUP8JDiDA70NHnJBUl17+pKkJYdrRKlCtNq6LEvf6
	 dD2/AwLTJMVxObnTPKSXQ2TZdxIYLsaEiXHYoLpZCEtTpN8BK0vR63knTgJP5pD8MP/Cp
	 p6o73aoCdEcHTNt7sX+uYIkFlkwc1ZLNvcaEPj13IZPHl8nf94itUbyetfBvoSr+wobR3
	 CXFp//OxgnqyIG5zXN4AfNb7h3cY3JGlCxhQuSN5+aXtC8bnjQncwpcEFyHucdi57zQVp
	 t4f8qmnoOMLEzu2+FK3tcfAp+FDSLZvgnMmmkIoOiWzJ4+qORwEXzC425YjVmRfyPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgAAcoV3;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAAF606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAAAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgAAcoV3
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so854489a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017806; x=1797622606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A9CHm2lDx/gO6oKIokrv96xqTk97Jq7638550iyK/pQ=;
        b=bgAAcoV3eTJLeX7acM1Wp/hQJFFCjflQ9pFz5MCmKFKjKIhKoEYtN6ry5aCAbj0E2T
         sG/LTcpbRhC6dLjypBidcm87QzUR/xI7pYZLG9gy4W1/LP2kKK4MQqdxD3wjlpK12ruE
         LOQF9lNjciH3fgo7EJdNIyt1xsqhPxb6jgzzrCcYddok/clAAmrTIKmq8wYWANskgDnE
         wLIUWW5u5cTDRI/Olwz2mMNVGaKd4Cdj9sDaxdYAAg/wE42DzUvG0LGSdPqreai/tSIL
         lIXb7FiPQMAFl7xmFJLZ8kQ36YnDsmU+X9GFvflmpgrpEz1CR/7WZR+gi2qMZABC+Jw1
         73dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017806; x=1797622606;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A9CHm2lDx/gO6oKIokrv96xqTk97Jq7638550iyK/pQ=;
        b=A62AA1fyN85BIDSw0s8nCO+SBj77XKQygourFsHvK1D+aR59Utv0/I2oJWPT4IUIYa
         q1wYo4101QVLOKKQL0HCbnCMR4j5XDIR9MF2wc4NkhXdpE4rO5HL6ODAzxdH8dJewsKF
         sHYQTlnkG0DAnLacXAuYkqm59Q2Dy5wzrGAk/8G3ChVs5CD9mO5lQOfC1RkAQvdKTSD7
         NfkDi33rIrgCGsHdGpk/7YeYLWHzyisymeb0vH6Tl/y6OIZmG0r6qWCwSR68CC+3FXgP
         K5LuFR9rNMCwyOfh5ze8miXqjoXD9c152+FVTLXpreuOSXilbG6/Fj/ERuTV4RsbAoqK
         JQUw==
X-Gm-Message-State: AB4q+uE8qnEiqhR7ojK+hBfKZ0epCmeyOZKCTB2JfGQZMBq7H630Divd
	DE0sAsPEhrjCutORaJMH40WhZJWp+6ntE2QA1gaEpVzPo1knFR2xUzXP
X-Gm-Gg: AZFdTZf+RCW6iAPDAOB8/ltGSHfAM+66RgX1ZAatbJ965TmKFBV+BTbhrCR4lKqLPcQ
	BM3IJjZA/bfUQ1xgkuuMpDkpE1Euqr2AEGkp5ZQP0u9wQVU6DtSwjMbLF6OUP3/fz1t8RySmwV0
	LA+/rdO2PzPuxTT637/OADZNjUMuzPEjZXARupKWVYwTt6l1aCMMXOxgrtqREgqMRarQdWlpwaB
	DI4uiEIe0b/aCmFht5cEZemggXVjYfYQqazdFF5p1gAlRyrlqRrq8AC/qBxFppp9Mn5F2BNiR36
	n6uF7yn2xaae2ZYPHUZ4zwMaeIm+vOCYm1b+YnKVXklaQwYHi3G2ePy8N9Ho+35ppprsE0jO1YW
	Xi7MOIrEx6SMvEey8Gjuf8ty0+YKhUzR77trhePEcZ+Jj9BkCxXMzG9vCUwasYcYMGJ8cWC3VlF
	mMcBKtn1ff+jds87hGjqZ9Zwg0gtilWyvEBmfWsv8/F29+J+Gr+YNpORRqhOf30x2nSpBkyEyhw
	uShUUAwnY6q2NQT1zopVbDJ+VeUp6ALKL68WoWv+EqfRQme8Oj3FyLul+dSf4rtlhL5eqGPRTWq
	fZpjOGF12NZcJrIqwrL/sRlY4DvN87jXzhjWWNf1rl3yLc/PxI4Wo65IOKCurH4VLljzNOnEQRe
	+EqxV6OwYaE4CWUoylaggQy4xnA0jkkbgdwGe+CP2Y0XL6A==
X-Received: by 2002:a17:90b:568d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b8ba1c737emr3281903a91.5.1797017806100;
        Fri, 11 Dec 2026 11:36:46 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm3127806a91.0.2026.12.11.11.36.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:36:45 -0800 (PST)
Subject: [net-next PATCH 4/5] fbnic: Reject a short MAC address attribute from
 firmware
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:34:27 -0800
Message-ID: 
 <179701766782.268913.11171596259009886525.stgit@ahduyck-xeon-server.home.arpa>
In-Reply-To: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
References: 
 <179701687884.268913.17750237306935361223.stgit@ahduyck-xeon-server.home.arpa>
User-Agent: StGit/1.5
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

From: Alexander Duyck <alexanderduyck@fb.com>

The TLV validator accepts a binary attribute of any length up to the
size in its index, but the fbnic_tlv_attr_addr_copy function always
copies ETH_ALEN bytes. A short MAC address attribute is read past its
end, and past the end of the message if it is the last attribute.

Check the length in the fbnic_tlv_attr_addr_copy function and return an
error. Parse the BMC addresses into a local copy and only store them if
all of them are valid. Fail the TLV self-test on the error.

Fixes: 20d2e88cc746 ("eth: fbnic: Add initial messaging to notify FW of our presence")
Fixes: d522b1b00480 ("eth fbnic: TLV support for use by MBX self test")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c  |   15 +++++---
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.c |   51 +++++++++++++++++++--------
 drivers/net/ethernet/meta/fbnic/fbnic_tlv.h |    2 +
 3 files changed, 46 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
index 8b75e2bb4709..b98db110bc8e 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
@@ -614,6 +614,7 @@ static int fbnic_fw_parse_bmc_addrs(u8 bmc_mac_addr[][ETH_ALEN],
 {
 	int attr_len = le16_to_cpu(attr->hdr.len) / sizeof(u32) - 1;
 	struct fbnic_tlv_msg *mac_results[8];
+	u8 mac_addr[8][ETH_ALEN] = {};
 	int err, i = 0;
 
 	/* Make sure we have enough room to process all the MAC addresses */
@@ -627,13 +628,15 @@ static int fbnic_fw_parse_bmc_addrs(u8 bmc_mac_addr[][ETH_ALEN],
 	if (err)
 		return err;
 
-	/* Copy results into MAC addr array */
-	for (i = 0; i < len && mac_results[i]; i++)
-		fbnic_tlv_attr_addr_copy(bmc_mac_addr[i], mac_results[i]);
+	/* Parse into a zeroed copy and only store it if every address is valid
+	 */
+	for (i = 0; i < len && mac_results[i]; i++) {
+		err = fbnic_tlv_attr_addr_copy(mac_addr[i], mac_results[i]);
+		if (err)
+			return err;
+	}
 
-	/* Zero remaining unused addresses */
-	while (i < len)
-		eth_zero_addr(bmc_mac_addr[i++]);
+	memcpy(bmc_mac_addr, mac_addr, len * ETH_ALEN);
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_tlv.c b/drivers/net/ethernet/meta/fbnic/fbnic_tlv.c
index 3ef3935c0419..69bbf23a38ba 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_tlv.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_tlv.c
@@ -724,12 +724,21 @@ struct fbnic_tlv_msg *fbnic_tlv_test_create(struct fbnic_dev *fbd)
 	return NULL;
 }
 
-void fbnic_tlv_attr_addr_copy(u8 *dest, struct fbnic_tlv_msg *src)
+/**
+ * fbnic_tlv_attr_addr_copy - Copy a MAC address out of an attribute
+ * @dest: Buffer of ETH_ALEN bytes to copy the address into
+ * @src: Attribute holding the address
+ *
+ * Return: zero on success, or -EINVAL if the attribute is not ETH_ALEN long.
+ **/
+int fbnic_tlv_attr_addr_copy(u8 *dest, struct fbnic_tlv_msg *src)
 {
-	u8 *mac_addr;
+	if (le16_to_cpu(src->hdr.len) != sizeof(*src) + ETH_ALEN)
+		return -EINVAL;
+
+	memcpy(dest, fbnic_tlv_attr_get_value_ptr(src), ETH_ALEN);
 
-	mac_addr = fbnic_tlv_attr_get_value_ptr(src);
-	memcpy(dest, mac_addr, ETH_ALEN);
+	return 0;
 }
 
 /**
@@ -739,9 +748,12 @@ void fbnic_tlv_attr_addr_copy(u8 *dest, struct fbnic_tlv_msg *src)
  *
  * Copies attributes into structure. Any attribute that doesn't exist in the
  * results array is not populated.
+ *
+ * Return: negative value if the MAC address array or one of the MAC
+ * address attributes is malformed, or 0.
  **/
-static void fbnic_tlv_parser_test_attr(struct fbnic_tlv_test *str,
-				       struct fbnic_tlv_msg **results)
+static int fbnic_tlv_parser_test_attr(struct fbnic_tlv_test *str,
+				      struct fbnic_tlv_msg **results)
 {
 	struct fbnic_tlv_msg *array_results[4];
 	struct fbnic_tlv_msg *attr;
@@ -757,8 +769,11 @@ static void fbnic_tlv_parser_test_attr(struct fbnic_tlv_test *str,
 	str->test_s16 = fta_get_sint(results, FBNIC_TLV_TEST_MSG_S16);
 
 	attr = results[FBNIC_TLV_TEST_MSG_MAC_ADDR];
-	if (attr)
-		fbnic_tlv_attr_addr_copy(str->test_mac, attr);
+	if (attr) {
+		err = fbnic_tlv_attr_addr_copy(str->test_mac, attr);
+		if (err)
+			return err;
+	}
 
 	attr = results[FBNIC_TLV_TEST_MSG_ARRAY];
 	if (attr) {
@@ -769,11 +784,11 @@ static void fbnic_tlv_parser_test_attr(struct fbnic_tlv_test *str,
 						 fbnic_tlv_test_index,
 						 FBNIC_TLV_TEST_MSG_MAC_ADDR,
 						 4);
-		if (!err) {
-			for (i = 0; i < 4 && array_results[i]; i++)
-				fbnic_tlv_attr_addr_copy(str->test_mac_array[i],
-							 array_results[i]);
-		}
+		for (i = 0; !err && i < 4 && array_results[i]; i++)
+			err = fbnic_tlv_attr_addr_copy(str->test_mac_array[i],
+						       array_results[i]);
+		if (err)
+			return err;
 	}
 
 	str->test_true = !!results[FBNIC_TLV_TEST_MSG_FLAG_TRUE];
@@ -784,6 +799,8 @@ static void fbnic_tlv_parser_test_attr(struct fbnic_tlv_test *str,
 		string = fbnic_tlv_attr_get_value_ptr(attr);
 		strscpy(str->test_string, string, FBNIC_TLV_TEST_STRING_LEN);
 	}
+
+	return 0;
 }
 
 static void fbnic_tlv_test_dump(struct fbnic_tlv_test *value, char *prefix)
@@ -812,7 +829,9 @@ int fbnic_tlv_parser_test(void *opaque, struct fbnic_tlv_msg **results)
 	int err;
 
 	memset(&result_struct, 0, sizeof(result_struct));
-	fbnic_tlv_parser_test_attr(&result_struct, results);
+	err = fbnic_tlv_parser_test_attr(&result_struct, results);
+	if (err)
+		return err;
 
 	if (memcmp(&test_struct, &result_struct, sizeof(test_struct))) {
 		fbnic_tlv_test_dump(&result_struct, "fbnic: found - ");
@@ -831,7 +850,9 @@ int fbnic_tlv_parser_test(void *opaque, struct fbnic_tlv_msg **results)
 		return err;
 
 	memset(&result_struct, 0, sizeof(result_struct));
-	fbnic_tlv_parser_test_attr(&result_struct, nest_results);
+	err = fbnic_tlv_parser_test_attr(&result_struct, nest_results);
+	if (err)
+		return err;
 
 	if (memcmp(&test_struct, &result_struct, sizeof(test_struct))) {
 		fbnic_tlv_test_dump(&result_struct, "fbnic: found - ");
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_tlv.h b/drivers/net/ethernet/meta/fbnic/fbnic_tlv.h
index 92d2817d0291..048902ac0b74 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_tlv.h
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_tlv.h
@@ -138,7 +138,7 @@ int fbnic_tlv_attr_put_string(struct fbnic_tlv_msg *msg, u16 attr_id,
 struct fbnic_tlv_msg *fbnic_tlv_attr_nest_start(struct fbnic_tlv_msg *msg,
 						u16 attr_id);
 void fbnic_tlv_attr_nest_stop(struct fbnic_tlv_msg *msg);
-void fbnic_tlv_attr_addr_copy(u8 *dest, struct fbnic_tlv_msg *src);
+int fbnic_tlv_attr_addr_copy(u8 *dest, struct fbnic_tlv_msg *src);
 int fbnic_tlv_attr_parse_array(struct fbnic_tlv_msg *attr, int len,
 			       struct fbnic_tlv_msg **results,
 			       const struct fbnic_tlv_index *tlv_index,


