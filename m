Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598450;
	b=V5Vt9liT9eFzkCnHq46VQW3w/LuITobiBBV+G65oohQUjpIkPiv7DizbTKnpMxfBiLda
	 P1otA0OXBvwBMCLvLvH6+/zLWl2F8onuTkncUmCpkbfRbPuaY9g77MZINLqntfp0Q7d8k
	 5TzQABarvJciVjT9F6xJ72L19bwdrQ3hO/pgv2kEA6I3dHfvvWr8PmsoSGVWmb4KRJ3bE
	 RRDVnAPRO9nrF7A7aCOE2kk92w4ndCbkthcsOgx93zaW3/t0Rlstd5q1Jq3ehtj0zAh7U
	 2f7TyK060IuSTxhIW9plhEzNedYFl9jyvYXX/zqOAofN2RDnwRFdfZqvmHvtAiPtL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sP5pIH9hnmZJK3NWoAHENpKlTOUfDKLjo/UGCRgh6LU=;
	b=RRxb32HmdPNrMMH3qvpMSTiFYjjP8RN/lBeC2NM7lhO8BWwtVWxg73Mh2W9ZGEsuA/D4
	 lVr39X5H2s3YmRsCPI2R+ZL6vE+10tUIXjzPfzJcONZWa2WvVwWDkb/OzM3RKfxYe3DQ5
	 t2HKUpDAgtpI9pbwtgQMqdBBVt8rQWG6vuICy4eIILdkX98uyCszbOfCpc4mQESRx1bX7
	 3lLG+WY9aCMTO5ZItVek0gWzoRdr25BPuqYy/iBxzRrgCafkkY65VFX7Qw1+KPfz2Po+G
	 EiQ2C6ngOrM4IygC9Qh6/5hiQba0WfB3WRNflpPn88u20V0X7MY2ZACXt/cXQXLLgiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ako/b3l1";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352AA606A682
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 02:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352AA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ako/b3l1
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so8935630eec.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 18:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598449; x=1799203249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sP5pIH9hnmZJK3NWoAHENpKlTOUfDKLjo/UGCRgh6LU=;
        b=ako/b3l1cgGSZ1VGe3RU94tlrijeeRX731u9kWiRZhO3SHVdISoj0Js9zmKK1AukIC
         WVBXIe/n3OqZzPHKqRWg6MX3vad+obiaOKsmv4iyKF6hqn92+t8KcFwgZpDjKB3qN4tF
         C/W1R3mm3AwuftPexq8sv7hX5wvk4JwRELjxandD9Ub8DvFC6OP/UKjUflgae8xfSX9T
         f+bRky9pjM3YS5ommtZ5afwQ7Trw4kLm0NVb/i0nsWW1b6OCSvu0GQAROLyy3FVQ86Dn
         Vp+ahVi8QPezHkT7wWnvxkWLMg8In766JEdZtgPwLgdr4stI4yyb/FFy/p5BBFffDHjw
         K8CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598449; x=1799203249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sP5pIH9hnmZJK3NWoAHENpKlTOUfDKLjo/UGCRgh6LU=;
        b=u9zgVC3mYvIeAm3IaT+FFs6JnN3JN7JTAt545jv7UJSaRVtPFi9+bmpLUBhRS7ucVz
         cZG5HaTFJWCKuoUvtYf7chGMjpjcnuIhoyB15wB87Gh/pKZBIy5W8QVTfC9PHBd+arS8
         35EKecgo/R14a2i1z0FxIB4r3Tg01tn+EyNg9xbohxhZ7IV82VoN4BoX6ywI5jy8rob6
         2lUmvqFoAiVchQr+NQ4nSf91wPQA2dyeBHvD7CnQQ9g4+pkW88iCFE5GxUBtI+NRHD2C
         OSQIwztBce0W3d7CQqYnXTqwvHbq9ZaSXRUd9NnohKWiZOsU4t1MXFZGLeP4JsY0piWf
         z1bA==
X-Gm-Message-State: AB4q+uFddBfeMkMmLY6ZmHDdh8HFi7sFh25DvH6vqsggCn/OrqoUhRGh
	/ANpLFh+cY97wD5vuVO6D7/HAhacBajFgacz3CeAHkEuP5JpzOwIu9j4DfPccQ==
X-Gm-Gg: AZFdTZf6kX/kp/r4yNsE9zQxAb9ERwAflhMaUNESrMShG3kVLydWxZ4CVcfVbMrdAfN
	aZLgdELkRFMbDEhYSMc5WUuPa7B2Hr9bnAj6sxMDQDzc4ZLgGva881SKEDFuXV/IuOCYt1ysepl
	AJZKwpgI/WFU80mLmY3uV1NUdjHA/SJXm5Ka95fLKeKEyS9z72OC4mV44NzLrHWBEMSc+ygXphM
	a56ln3rnV89pg+0z/+OBMisgEXsi/MRPKbkXujuVYCFVqESFFSv+EjjvC3yPgG3hJoD8SQhVMz+
	y/NRy5YICsbmiDq+SP7AihRmbvOSxMiB30NkMMTJpfrSlUwD6Aw6XKzF1W3kmf2wLlmGHqAU3qM
	5hMYiwAU2ETYn4kCyI6ANz6oi2nOCIXshzETBqzJY8+EU4mWTdj5++Q0QxlbXNFMfIgJLmAMucV
	9Qvq1M3vX956Fw8TMLblJVGwBdQ0PdyQPAwuYppCvckhXl+dbs/V5143xzoLcTM10OKTxv1jBRy
	FupEssK0PxbM1cTqG+TjkFeRwiO1wjmxw6fTW+MePEMOiV8DNy/0G1/81n92VnaGRpX557Uc+Q8
	z+CnF00YfU091eU8w798VIknThVqfSra3VeFkRWKbY7e4BaxrV5rXMU7Al/VQ7xFMa+Z8Fbh872
	EanrLkpSKW5BPNu9wnZTeOMOvu8mKQu9metYYrjB/HljHYqf/DywfkahMitLXM9VK61ZjztgP5r
	RTiD1eYdZUq+rtXkcGYANnjJaxbCOD9pr/wzZcR0wD1JmHITrgZGEJai8W9eI=
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr33055452eec.29.1798598449246;
        Tue, 29 Dec 2026 18:40:49 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm76313170eec.16.2026.12.29.18.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:48 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 3/3] net: dsa: mv88e6xxx: do not treat a trunk ID in the ATU as a port vector
Date: Tue, 29 Dec 2026 18:40:42 -0800
Message-ID: <20261230024042.78631-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230024042.78631-1-rosenp@gmail.com>
References: <20261230024042.78631-1-rosenp@gmail.com>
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

mv88e6xxx_port_db_load_purge() starts from the ATU entry that is already
there for the address. If that was learned on a LAG, its trunk flag is
set and its port vector holds the trunk ID, but the function changes it
as if it held ports:

- Loading a static unicast address, such as with "bridge fdb replace",
  overrides the port vector but keeps the flag, so the switch takes the
  new port vector for a trunk ID and sends frames for the address to the
  wrong ports.

- Loading a policy entry, for an ethtool rule that discards a unicast
  address, sets the bit of the port in the trunk ID.

- Removing an address from a port clears the bit of the port in the
  trunk ID. This either changes the ID or purges an entry that the LAG
  still uses.

When loading an address, drop the trunk ID and clear the flag, as if the
address had not been learned. When removing one, leave a trunk entry
alone, as the port is not in it.

Found by code inspection, and the first case reproduced on a Linksys
WRT3200ACM (88E6352) running 6.18. A bridge has bond0, a balance-xor bond
with lan1 as its only port, and wan as ports. An address is learned on
bond0, and then moved with:

  bridge fdb replace 02:00:00:00:00:77 dev wan master static

Of 20 frames sent to it from lan1, none leave wan if the flag is kept,
and all 20 do if it is cleared. All 20 also do either way for an address
that was not learned on the LAG before.

Fixes: 57e661aae6a8 ("net: dsa: mv88e6xxx: Link aggregation support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/chip.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 85b721d2ad86..68c4f55dff9f 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -2323,6 +2323,17 @@ static int mv88e6xxx_port_db_load_purge(struct mv88e6xxx_chip *chip, int port,
 		ether_addr_copy(entry.mac, addr);
 	}
 
+	/* The port vector of a trunk entry holds a trunk ID. There is no port
+	 * to remove from it, and nothing to keep when adding one.
+	 */
+	if (entry.trunk) {
+		if (!state)
+			return 0;
+
+		entry.trunk = false;
+		entry.portvec = 0;
+	}
+
 	/* Purge the ATU entry only if no port is using it anymore */
 	if (!state) {
 		entry.portvec &= ~BIT(port);
-- 
2.98.0

