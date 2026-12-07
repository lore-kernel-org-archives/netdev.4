Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620507;
	b=OCbSek+GW70ycW3k9n/IxPc0lJXykNupa4PObN3kbCzJBROq45FicRJEvp1Lq2BPFE10
	 6K0aEW0DD2lt+9wip6EFqr6Bpl4V0ZPiUK7VavTsbxn7TSCyjr78XumbT+q7CYv/UNWzq
	 RntVN21X6Rfn2NbD8/QMU5XRSpeu/7o/4dttBA1W+DjLr2QUHnP4ApDDEBChIkGIWGVTa
	 0tzPOJEBt3Od+PQ/ra4Zf1sfM8FlrRT73tClZhE6zFxKo3HDb9m4BAGkFJNFv+CDp0Qnz
	 L8jo5BDdl5Wcwo2VbVxtPB3KBNGQ5/Gv1itSvhMTcno7h7hkXxHZhmjq29pqaTjimzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCSR1NICAAW0BeGc647D+JA9NVgu7vYX4eLqTNADaFo=;
	b=zQrNP4hCP0unv/bjZk/GDQoM/I9zJ/GLVlQ/gct+Ye17eaDWWrWGxZftn3+6JO2qVILZ
	 1BPMIx1aOVPujnzQw4dUnSvbXDut+Mh+x6chmgaUevgX6Wnb6HiAC2nJEuUTis2OLh5AG
	 VVXW0ZAp/jxCkAMdWzV5SKP8rmPjUQyTvt7AO+17hu+dfCzIk8UseQg0nKiTzidUYCMy0
	 AzK7iDPfJf/uiB0XIjmY6uwLq57fQ4hvWNrymAtuQeTJI6giOl+/p99sqkjrcttW/cdHU
	 tjC5L/8z2UVnoLnp2ixpX7Ydab7xngP8PfETLjhyH9GmczKZXpxeKb5P0qCnVAal5og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lcy+ePS1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06FD606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 05:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lcy+ePS1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so1456453eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 21:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620506; x=1797225306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCSR1NICAAW0BeGc647D+JA9NVgu7vYX4eLqTNADaFo=;
        b=Lcy+ePS1gPzStbIr7hPvLsi1IJcTe0AUxDn25uaLPUn3QvVGkGeAAYME6a1so08p+h
         scmcH7OEil+k27mw7qVLPHrFDGwZlI/+12BiMiIGa9bv+Z3Tpj8mrezkyAyh/Clb6pWF
         yYdPyB+UCZomzIEzT57ke+VUlK2GdXyGUvcBCr6xPoSIguBnYvPWDrUV8ZMUx0jDiVjA
         +gz+gY2Jk8xC/9mFlL734d/wHRhib71WsFZ+8NRzDSko6P2QIUhCTcFIlpVbkegzgye3
         XqFqKnc2Rfzx4jG5wLsZLwHM/5FHTNLx4j4n99Ois2pv+oGqo2c4ncmAEevQjrRAFwpn
         7noA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620506; x=1797225306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCSR1NICAAW0BeGc647D+JA9NVgu7vYX4eLqTNADaFo=;
        b=iJsBG6XAZsndkwAdUOC0JsyApL2jBzpgqqsBssciaB7/NQy0NjkEKYDWA26U1Sdcba
         /DvN+THsgat0KrBQde9I25DCKrTec3fF6gD30/89babe7ex5ssvxocs+kjPBFxMFmLBu
         lQGBoCGTQoytKGX8CXcFE4A8+A0pcySOQvt4q/RzhZgk2teFpbSMcRdmOv9kZ5J3Z9cd
         YK0n2RZ+4lZOZjnE9yXLLzukWthtWgjVfwJ0+9liMQASk84BwwBfmVcXl7IwCxYDZumW
         xoelE/Vjn8d2skQYgaJpmewIs/EFGxB4grY1NCue65pJ7/qtFK/vubTKGycECqWSQHET
         r4Kw==
X-Gm-Message-State: AB4q+uGX99mthasgqSMiXe3bp6Kh+p5hMvy/zjysmL0SEiRjASgc2eMZ
	GGyH/AcGyuj48yRBovqM1GkHq5eZetceQiu2Rt1B4yLWE7J0NJTb9DDtTwdJZQ==
X-Gm-Gg: AZFdTZdS2aJTQ7SgrtOYYbr0+az7+KiGeZ0jEFZO2uFpChMBYOXJwR5UZDWqd31hl7f
	7pU78DiLDqLGh0sXo3Y6bCbbExm7v+yTQmUkd1t+4SN/UFk0iQdQBEJ2b8dql+0hKfNnlT6S0tv
	1PUVGmPBkpoWy+272OGjcBw7fTPsUeh8uqh6sueMPdju/Tg5eteUAG1SA97X4QJnpNwfYi6iSQI
	m5iKITDd5TVkQghHa6oWOBZ5xcbXCiEjcbVdpEKqXOXIiv3uI27kchJ8XLg+z/HFob3W387VL6c
	Y2sur58yxYMacF7WeRdP84QVS4aNCWufzC2K1pxoA56BRSc9wJYTRLk7FEhDrrf4ihU76galx2l
	PyLy0YfMH77cpt8yJfalMq2INQmr4X8WBZClnc02rQ2RdwKphUNhpDNHeOQgZ0tscRN0BsIRUPb
	GHUcNFJMV1lNKdqGsM/heVwtyJLTt+sokGPCqR8H+m1B1HHmB54euHXdRmEIcfhqbISnIem44ZV
	amRoH8WS83Ky9OmtQ13TA3gDiaoiwhbPTPfuWlyBZ0JHfNreVX1pt5vU9M8DdoLIBESCv6M7eqK
	qHAZHFVebC87oUpmd4E3wNbfeN7t211s7GrYxTZzdLlkYv9B8iiS6c4SB32iD8T5I3OcSR00Yul
	COqQklpAUnOTUPYcHH9mTs6oZzgOCOXG0NqRNCNfAEg9hhA==
X-Received: by 2002:a05:693c:69d8:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3875200e64dmr9131203eec.5.1796620505852;
        Sun, 06 Dec 2026 21:15:05 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:afc7:9d8e:ef11:d35d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm42120493eec.2.2026.12.06.21.15.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:15:05 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH iproute2 1/2] tc: fix use-after-free in class show -g
Date: Sun,  6 Dec 2026 21:15:02 -0800
Message-ID: <20261207051503.1679950-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
References: <20261207051503.1679950-1-dave.seddon.ca@gmail.com>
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

graph_cls_show() frees the children of a class but leaves its
right_node pointing at the last one, and graph_indent() follows it.
Clear right_node once the children are freed.

  ip link add d1 type dummy
  tc qdisc add dev d1 root handle 1: htb
  tc class add dev d1 parent 1: classid 1:1 htb rate 1mbit
  tc class add dev d1 parent 1:1 classid 1:2 htb rate 1mbit
  tc class add dev d1 parent 1:2 classid 1:3 htb rate 1mbit
  tc -g class show dev d1

ASan reports a heap-use-after-free in graph_indent(). Without ASan,
the last line of the output has a stray "|".

Fixes: d954b34a1f8d ("tc class: Show classes as ASCII graph")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/tc_class.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tc/tc_class.c b/tc/tc_class.c
index 7f9c961d..ff0eda9d 100644
--- a/tc/tc_class.c
+++ b/tc/tc_class.c
@@ -282,6 +282,7 @@ static void graph_cls_show(FILE *fp, char *buf, struct hlist_head *root_list,
 		buf[0] = '\0';
 
 		graph_cls_show(fp, buf, &children, level + 1);
+		cls->right_node = NULL;
 		if (!cls->hlist.next) {
 			graph_indent(buf, cls, 0, 0);
 			strcat(buf, "\n");
-- 
2.56.0

