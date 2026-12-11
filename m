Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017950;
	b=S8xyq0lFYwokTzeukBLQWHfEdcMBT6cG24n+8uEjSGPwbmAcdDugmhOgXBRiRy8N8Swk
	 UCt1by1w7/OyL121XEYTdGcZ7vFPWQkwx8yY2Cc/ZSPUQt3HmeQUZExwwkXaXNl5r2575
	 s3yWSife7RHDDztXtfz6NlVQoGP9c2FyTaRrNKZ2TZkUo7DO47ahwsepYChGLnPqKjSLN
	 BOKVsr0whXs/OP+AkJ3jYbThVXklC9kGiZeukKEwngtuZiN6FLlPg2q9hlnD/LipCcCD+
	 2MKav3+fe7AAnu3FNqFVSVm55j49/qWYED+aTXBpnsVlwzzIM2Pg8ijG9lSus2e42Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=w0//t96CwkozxkVkhNQqTJCU+12syoh7+/f9Mg/MiWI=;
	b=UkfJQe6Fvf79BMJKvz3xpqWiG3dlXCDfh59uE4xQsMUWEabDZVAWT0xLIinqnn9WDh1C
	 WdvQU8zqf0nE6zXrvHXLCjuObHqhd9uwK5SmTM/2ELQd7cZuNNliE16GaVcjrCAiZSz5W
	 szTiB4nF/zc8WFddbYp/Y7cYHdhku+TduLc0sMa0mpks10k4CkRED5be51IsK97un3oWo
	 UcryNRCvG+6n7VfqwAV7oUE7i6z0X08zVSv6VLfjpjJkCbdsoiFnb7glQZd2JoNadmXaK
	 myXhHJ5YJwPNL20Z1Y+fn+YHe51LbS5piWvXdq20wX5OvJJwVTVbT52f9Eqc8jU71QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6iG4VT1;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C8E606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 19:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6iG4VT1
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so959136a91.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 11:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017949; x=1797622749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w0//t96CwkozxkVkhNQqTJCU+12syoh7+/f9Mg/MiWI=;
        b=S6iG4VT10VjKQPZpU0NeVa/x4ztb6aaUTNvNFEjHjDrz1de8DlGCZA5j/BRsU/U7iw
         H6IxI4syIze3fCkW/5lpR8Rq8Po6yZMPO/ru12DJS7+yXsfIMf+84u4yoZoutQ6K8fL7
         aAanzmkQmr0bRrFVVIh2VChv1Q6YXQy74zgQ5DNc/ePhylJYczYjYjkF2q7UplgH5n1T
         AmhZgIITa+NEeiEuLlXaQxnZI2gww9lbqzM1pkKNmP8hj9eNZqsCrUIR9i3XdmhJ9Nmj
         KRQtbfuPi6lulFLGPMI1w25GNQydhn7W7WaitYrwI8+RZWr0y5hWkwODYy8mAH1PuAYk
         W+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017949; x=1797622749;
        h=content-transfer-encoding:content-type:mime-version:user-agent
         :references:in-reply-to:message-id:date:cc:to:from:subject:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0//t96CwkozxkVkhNQqTJCU+12syoh7+/f9Mg/MiWI=;
        b=kol2wKdK2zfi1ttuDxHKdI/Qv3Xk4AChNg0VI+639h+ulgQmzvlETnR4ivW5xfIZRA
         IKe8x6EtOfMQwkdHY63BxGOHY+Z9VNmYtHqyOdq+XAQygds0OoTGITiNXeSM+nnmGCYP
         LAxqqRBDwwszaruEPqEieGSuqpwEZtWXPy84iofbVn2MsjehSYWZRi81C3R6kkGtNEJB
         6ImG9fHFnHWIG7sGzB9falGCrZFsyLpcA+JMMposhgULMPryfPVmKGHWAUdh5cIwwMeQ
         ew0G7o/p158Rol+o12JEXHhPuGDbYcwBpKoj0UzkQ2tNKlLwBmkjCxypmae7lJBDs8X4
         +gfQ==
X-Gm-Message-State: AB4q+uEWxViaCn45bAnBhkJ5CxRUKX7zqocjtzLZsAWUbFKbo5OLPbAp
	a979VTQAYxNWgs/7gNHSI4yGOHDqWRQjmc+GTuSPgq6xAgm9+RAkbSRm
X-Gm-Gg: AZFdTZeO3AfPkJWn8WCg4AOA43D9l3r+6GkOJb+1nr8s9l6guJHfK3SHyqAmNKHwJ/+
	7xJTh+sBdh8EHNbWDKZu21UZONk7AbJYEdL+JMiUqiWUsL53WqJnipx8BroO1H1vNMQoZRHmGO0
	MQ3+kgzpAtxh+xBOlifouKPCzpgP8NniWZZLEW3vZaDldpGBlqBq+gbRs3REDQIFIsfqi88BA0A
	aPOtUaXr4GuwUgMTdjoH/IwKGr+g0vNWDedPb5k/VUIKvZ4NUAaTRz0hWNz8jkRWKLLVhXRZiFB
	imLG4SS4kLEdwEt8mDKzxrLvBK+Qwjlpw534Cqt3dIxiYDxMnUV0zsmcr7GGOMBw8XpvyPQjtGp
	QqPbr5cEyO9+sX20SGBDlA9tzftz2tE7SxB+1iexSAezNWnJlGynhDX0J/A7xwjR7tWHpWeOlgy
	4J9deUKgXEdfT5YeJ1GL4oMmSCEEvRWwuY6FOTlK8lCwQpKGP3+cNqekUNgV2Ly9c8gPewaBhBe
	e9ceT5B/99MN5cjyt6Gbjqjtcug0029wuFrmtY0r794jE5B6urjOAdDY7p0sPXhewJM0G75fkiZ
	ocj3PcWDWny/mte9hsb7BSuntl7J9LJqtAjhDO9NcpjxQxeLlUc1o0DUkjrOz0cCL58wBzs1SRR
	L4XFJSIeCdMUQ3ZdrPiRphSwGEh5A8XWxGFgThdN140GkXw==
X-Received: by 2002:a17:90b:35cc:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b8ba7e38fbmr2895304a91.24.1797017949314;
        Fri, 11 Dec 2026 11:39:09 -0800 (PST)
Received: from ahduyck-xeon-server.home.arpa ([98.97.38.201])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm5153273a91.1.2026.12.11.11.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:39:08 -0800 (PST)
Subject: [net-next PATCH 5/5] fbnic: Check the QSFP read data attribute
 against the requested length
From: Alexander Duyck <alexander.duyck@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 horms@kernel.org, kernel-team@meta.com, kuba@kernel.org, pabeni@redhat.com
Date: Fri, 11 Dec 2026 11:36:51 -0800
Message-ID: 
 <179701781127.268913.742260074934222207.stgit@ahduyck-xeon-server.home.arpa>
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

The fbnic_fw_parse_qsfp_read_resp function copies the requested length
out of the FBNIC_FW_QSFP_DATA attribute without checking its size. The
TLV validator accepts raw data attributes of any size, so a short
attribute makes the copy read past it, and the bytes are returned to
userspace through the module EEPROM read.

Reject a data attribute shorter than the requested length, as the
fbnic_fw_parse_coredump_resp function does.

Fixes: bb6a22651b89 ("eth: fbnic: Read module EEPROM")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
---
 drivers/net/ethernet/meta/fbnic/fbnic_fw.c |    6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
index b98db110bc8e..c11d98223e40 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_fw.c
@@ -1408,6 +1408,12 @@ static int fbnic_fw_parse_qsfp_read_resp(void *opaque,
 		goto msg_err;
 	}
 
+	if (length > le16_to_cpu(data_hdr->hdr.len) - sizeof(u32)) {
+		dev_err(fbd->dev, "length greater than size of message\n");
+		err = -EINVAL;
+		goto msg_err;
+	}
+
 	/* Copy data */
 	data = fbnic_tlv_attr_get_value_ptr(data_hdr);
 	memcpy(cmpl_data->u.qsfp.data, data, length);


